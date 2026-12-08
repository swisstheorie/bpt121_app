from pathlib import Path
import subprocess as sp
import hashlib
import struct
import json
import os
import zipfile

def run(*args, env=None):
    sp.run(list(args), check=True, env=env)

def sim(*args):
    return sp.check_output(
        ["xcrun", "simctl", *args], text=True
    )

root = Path("build/store_screenshots").resolve()
root.mkdir(parents=True, exist_ok=False)

devices = json.loads(sim("list", "devices", "available", "-j"))["devices"]

targets = {
    "iphone": (
        ["iPhone 16 Pro Max", "iPhone 17 Pro Max"],
        (1320, 2868)
    ),
    "ipad": (
        ["iPad Pro 13-inch (M4)", "iPad Pro 13-inch (M5)"],
        (2064, 2752)
    ),
}

scenes = [
    "01_home",
    "02_learning",
    "03_questions",
    "04_simulation",
    "05_statistics",
    "06_favorites_mistakes",
    "07_premium",
    "08_dark_mode",
]

selected = {}

for kind, (names, size) in targets.items():
    matches = [
        d for runtime, entries in sorted(devices.items(), reverse=True)
        for d in entries
        if d.get("isAvailable", False) and d["name"] in names
    ]

    if not matches:
        raise RuntimeError("Required simulator unavailable: "+kind)

    selected[kind] = matches[0]

manifest = []
hashes = set()

for kind, device in selected.items():

    udid = device["udid"]
    booted_here = device["state"] != "Booted"

    try:
        if booted_here:
            run("xcrun", "simctl", "boot", udid)

        run("xcrun", "simctl", "bootstatus", udid, "-b")

        try:
            run(
                "xcrun", "simctl", "status_bar", udid, "override",
                "--time", "9:41",
                "--dataNetwork", "wifi",
                "--wifiMode", "active",
                "--wifiBars", "3",
                "--cellularMode", "active",
                "--cellularBars", "4",
                "--batteryState", "discharging",
                "--batteryLevel", "100"
            )
        except sp.CalledProcessError:
            print("STATUS_BAR_OVERRIDE_WARNING: continuing capture", flush=True)


        for language in ["de", "fr", "it"]:

            output = root/kind/language
            output.mkdir(parents=True)

            env = dict(os.environ)
            env["SCREENSHOT_OUTPUT_DIR"] = str(output)

            run(
                "flutter", "drive",
                "--driver=test_driver/store_screenshot_driver.dart",
                "--target=integration_test/store_screenshot_smoke_test.dart",
                "-d", udid,
                "--debug",
                "--dart-define=SCREENSHOT_LANGUAGE="+language,
                env=env
            )

            expected = {
                language+"_"+scene+".png"
                for scene in scenes
            }

            actual = {p.name for p in output.glob("*.png")}
            assert actual == expected, (kind, language, actual)

            for p in sorted(output.glob("*.png")):

                data = p.read_bytes()

                assert data[:8] == bytes.fromhex("89504e470d0a1a0a")
                assert data[12:16] == b"IHDR"

                size = struct.unpack(">II", data[16:24])

                assert size == targets[kind][1], (str(p), size)

                digest = hashlib.sha256(data).hexdigest()

                assert digest not in hashes, ("Duplicate screenshot", str(p))

                hashes.add(digest)

                manifest.append({
                    "device": device["name"],
                    "language": language,
                    "file": str(p.relative_to(root)),
                    "width": size[0],
                    "height": size[1],
                    "sha256": digest
                })

                print("SCREENSHOT_PASS", p, size, flush=True)

    finally:
        sp.run(["xcrun", "simctl", "status_bar", udid, "clear"])

        if booted_here:
            sp.run(["xcrun", "simctl", "shutdown", udid])

assert len(manifest) == 48

(root/"manifest.json").write_text(
    json.dumps(manifest, indent=2)
)

with zipfile.ZipFile(
    root.parent/"BPT121-2027-STORE-SCREENSHOTS-48.zip",
    "w",
    zipfile.ZIP_DEFLATED
) as archive:

    for p in sorted(root.rglob("*")):
        if p.is_file():
            archive.write(p, p.relative_to(root))

print("SCREENSHOTS_GENERATED=48/48")
print("SCREENSHOT_RESOLUTION=PASS")
print("SCREENSHOT_UNIQUENESS=PASS")

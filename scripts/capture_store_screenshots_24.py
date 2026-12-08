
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

root = Path("build/store_screenshots_24").resolve()
root.mkdir(parents=True, exist_ok=False)

targets = {
    "iphone": (
        ["iPhone 16 Pro Max", "iPhone 17 Pro Max"],
        (1320, 2868),
    ),
    "ipad": (
        ["iPad Pro 13-inch (M4)", "iPad Pro 13-inch (M5)"],
        (2064, 2752),
    ),
}

languages = ["de", "fr", "it"]

scenes = [
    "01_home",
    "02_learning",
    "03_questions",
    "04_premium",
]

manifest = []
errors = []
hashes = set()
selected = {}

def problem(message):
    errors.append(message)
    print("SCREENSHOT_HOLD: "+message, flush=True)

def validate(output, kind, language, device):

    expected = {
        language+"_"+scene+".png"
        for scene in scenes
    }

    actual = {
        p.name for p in output.glob("*.png")
    }

    if actual != expected:
        problem(
            kind+"/"+language+
            " missing="+str(sorted(expected-actual))+
            " unexpected="+str(sorted(actual-expected))
        )

    for filename in sorted(expected & actual):

        p = output/filename

        try:
            data = p.read_bytes()

            assert data[:8] == bytes.fromhex("89504e470d0a1a0a")
            assert data[12:16] == b"IHDR"

            size = struct.unpack(">II", data[16:24])

            assert size == targets[kind][1], size

            digest = hashlib.sha256(data).hexdigest()

            assert digest not in hashes, "duplicate image"

            hashes.add(digest)

            manifest.append({
                "device": device["name"],
                "kind": kind,
                "language": language,
                "file": str(p.relative_to(root)),
                "width": size[0],
                "height": size[1],
                "sha256": digest
            })

            print("SCREENSHOT_PASS",p,size,flush=True)

        except Exception as exc:
            problem(str(p)+": "+str(exc))

try:

    devices = json.loads(
        sim("list","devices","available","-j")
    )["devices"]

    for kind,(names,size) in targets.items():

        matches = [
            d
            for runtime,entries in sorted(
                devices.items(),reverse=True
            )
            for d in entries
            if d.get("isAvailable",False)
            and d["name"] in names
        ]

        if not matches:
            problem("Simulator unavailable: "+kind)
            continue

        selected[kind] = matches[0]

    for kind,device in selected.items():

        udid = device["udid"]
        booted_here = device["state"] != "Booted"

        try:

            if booted_here:
                run("xcrun","simctl","boot",udid)

            run("xcrun","simctl","bootstatus",udid,"-b")

            try:
                run(
                    "xcrun","simctl","status_bar",
                    udid,"override",
                    "--time","9:41",
                    "--dataNetwork","wifi",
                    "--wifiMode","active",
                    "--wifiBars","3",
                    "--cellularMode","active",
                    "--cellularBars","4",
                    "--batteryState","discharging",
                    "--batteryLevel","100"
                )
            except sp.CalledProcessError:
                print("STATUS_BAR_WARNING",flush=True)

            for language in languages:

                output = root/kind/language
                output.mkdir(parents=True)

                env = dict(os.environ)
                env["SCREENSHOT_OUTPUT_DIR"] = str(output)

                print(
                    "CAPTURE_START="+kind+"/"+language,
                    flush=True
                )

                try:
                    run(
                        "flutter","drive",
                        "--driver=test_driver/store_screenshot_driver.dart",
                        "--target=integration_test/store_screenshot_24_test.dart",
                        "-d",udid,
                        "--debug",
                        "--dart-define=SCREENSHOT_LANGUAGE="+language,
                        env=env
                    )
                except Exception as exc:
                    problem(
                        kind+"/"+language+
                        " driver failure: "+str(exc)
                    )

                validate(output,kind,language,device)

        except Exception as exc:
            problem(kind+" simulator failure: "+str(exc))

        finally:

            sp.run([
                "xcrun","simctl","status_bar",
                udid,"clear"
            ],check=False)

            if booted_here:
                sp.run([
                    "xcrun","simctl","shutdown",udid
                ],check=False)

except Exception as exc:
    problem("Global capture failure: "+str(exc))

finally:

    expected_groups = {
        (kind,language)
        for kind in targets
        for language in languages
    }

    for kind,language in sorted(expected_groups):

        count = sum(
            item["kind"]==kind
            and item["language"]==language
            for item in manifest
        )

        if count != 4:
            problem(
                kind+"/"+language+
                " valid images="+str(count)+"/4"
            )

    success = len(manifest)==24 and not errors

    status = "PASS" if success else "HOLD"

    result = {
        "status":status,
        "expected":24,
        "valid":len(manifest),
        "errors":errors,
        "images":manifest
    }

    (root/"manifest.json").write_text(
        json.dumps(result,indent=2)
    )

    lines = [
        "SCREENSHOT_JOB="+status,
        "SCREENSHOTS="+str(len(manifest))+"/24",
        "IPA_BUILD=NOT_PERFORMED",
        "APPLE_UPLOAD=NOT_PERFORMED"
    ]

    lines.extend(errors)

    (root/"RESULT.txt").write_text(
        "\n".join(lines)+"\n"
    )

    with zipfile.ZipFile(
        root.parent/"BPT121-2027-STORE-SCREENSHOTS-24.zip",
        "w",zipfile.ZIP_DEFLATED
    ) as archive:

        for item in manifest:
            p = root/item["file"]
            archive.write(p,item["file"])

        for filename in ["manifest.json","RESULT.txt"]:
            archive.write(root/filename,filename)

    print("\n".join(lines),flush=True)

if not success:
    raise SystemExit(1)

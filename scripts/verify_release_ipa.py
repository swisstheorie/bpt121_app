from pathlib import Path
import subprocess as sp
import plistlib
import tempfile
import zipfile
import hashlib
import json

files = list(Path("build/ios/ipa").glob("*.ipa"))

assert len(files) == 1

ipa = files[0]

with tempfile.TemporaryDirectory() as temp:

    root = Path(temp)

    sp.run(["ditto", "-x", "-k", str(ipa), temp], check=True)

    apps = list((root/"Payload").glob("*.app"))

    assert len(apps) == 1

    app = apps[0]

    with (app/"Info.plist").open("rb") as f:
        info = plistlib.load(f)

    assert info["CFBundleIdentifier"] == "ch.swisstheorie.bpt121"
    assert info["CFBundleShortVersionString"] == "1.0.5"
    assert info["CFBundleVersion"] == "31"

    assert set(info["CFBundleLocalizations"]) == {"de", "fr", "it"}
    assert info["CFBundleDevelopmentRegion"] == "de"

    for language in ["de", "fr", "it"]:
        assert (app/(language+".lproj")/"InfoPlist.strings").is_file()

    assert not (app/"en.lproj").exists()

    sp.run(
        ["codesign", "--verify", "--deep", "--strict", str(app)],
        check=True
    )

    assert (app/"embedded.mobileprovision").is_file()

    profile = plistlib.loads(sp.check_output([
        "security", "cms", "-D",
        "-i", str(app/"embedded.mobileprovision")
    ]))

    assert profile["Entitlements"]["application-identifier"].endswith(
        ".ch.swisstheorie.bpt121"
    )

    assert not profile["Entitlements"].get("get-task-allow", False)


manifest_path = Path("build/store_screenshots/manifest.json")

screenshots_ok = False

if manifest_path.exists():
    try:
        manifest = json.loads(manifest_path.read_text())
        screenshots_ok = len(manifest) == 48
    except (ValueError, OSError):
        screenshots_ok = False

lines = [
    "IPA_VALIDATION=PASS",
    "PACKAGE=ch.swisstheorie.bpt121",
    "VERSION=1.0.5",
    "BUILD=31",
    "LANGUAGES=DE,FR,IT",
    "CODESIGN=PASS",
    "SCREENSHOTS="+("48/48" if screenshots_ok else "HOLD"),
    "IPA_SHA256="+hashlib.sha256(ipa.read_bytes()).hexdigest(),
    "TESTFLIGHT_UPLOAD_PENDING=TRUE",
]

Path("build/BPT121-2027-IOS-VALIDATION.txt").write_text(
    chr(10).join(lines)+chr(10)
)

print(chr(10).join(lines))

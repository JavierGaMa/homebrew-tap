import base64
import hashlib
import json
import re
import sys
from pathlib import Path

TAP = "https://github.com/JavierGaMa/homebrew-tap"


def checksum(path):
    with path.open("rb") as file:
        return hashlib.file_digest(file, "sha256").hexdigest()


def replace_line(text, pattern, line):
    result, count = re.subn(pattern, line, text, flags=re.MULTILINE)
    if count != 1:
        raise ValueError(f"Expected one match for {pattern}")
    return result


def macos(assets, url, version):
    platforms = {}
    hashes = {}
    links = []
    for arch, target, label in (
        ("aarch64", "darwin-aarch64", "Apple Silicon"),
        ("x64", "darwin-x86_64", "Intel"),
    ):
        name = f"Beholder_{version}_{arch}"
        dmg = assets / f"{name}.dmg"
        archive = assets / f"{name}.app.tar.gz"
        signature = (assets / f"{archive.name}.sig").read_text().strip()
        if not dmg.stat().st_size or not archive.stat().st_size or not signature:
            raise ValueError(f"Incomplete release for {target}")
        base64.b64decode(signature, validate=True)
        hashes[arch] = checksum(dmg)
        platforms[target] = {"url": f"{url}/{archive.name}", "signature": signature}
        links.append(f"[{label}]({url}/{dmg.name})")

    text = Path("Casks/beholder.rb").read_text()
    text = replace_line(text, r'^  version "[^"]+"$', f'  version "{version}"')
    text = replace_line(text, r'^  sha256 arm: +"[a-f0-9]{64}",$', f'  sha256 arm:   "{hashes["aarch64"]}",')
    text = replace_line(text, r'^ +intel: +"[a-f0-9]{64}"$', f'         intel: "{hashes["x64"]}"')
    dmg_url = TAP + "/releases/download/macos-v#{version}/Beholder_#{version}_#{arch}.dmg"
    text = replace_line(text, r'^  url "[^"]+"$', f'  url "{dmg_url}"')
    text = replace_line(text, r'^  homepage "[^"]+"$', f'  homepage "{TAP}"')
    return {"version": version, "platforms": platforms}, text, f"{version} · " + " · ".join(links)


def android(assets, url, version, previous):
    apk = assets / f"beholder-{version}.apk"
    metadata = json.loads((assets / "beholder-update.json").read_text())
    code = metadata["versionCode"]
    size = apk.stat().st_size
    if type(code) is not int or code <= 0 or not 0 < size <= 256 * 1024 * 1024:
        raise ValueError("Invalid APK version code or size")
    if previous and code <= previous["versionCode"]:
        raise ValueError("Android versionCode must increase")
    manifest = {"versionName": version, "versionCode": code, "size": size, "sha256": checksum(apk)}
    if metadata != manifest:
        raise ValueError("APK does not match beholder-update.json")
    return manifest, f"[{apk.name}]({url}/{apk.name})"


def update(tag, assets):
    match = re.fullmatch(r"(macos|android)-v([0-9]+\.[0-9]+\.[0-9]+)", tag)
    if not match:
        raise ValueError(f"Invalid tag: {tag}")
    channel, version = match.groups()
    dest = Path("updates") / f"{channel}.json"
    previous = json.loads(dest.read_text()) if dest.exists() else None
    if previous:
        current = previous["version" if channel == "macos" else "versionName"]
        if current == version:
            return
        if tuple(map(int, version.split("."))) <= tuple(map(int, current.split("."))):
            raise ValueError(f"Cannot downgrade {current} to {version}")

    url = f"{TAP}/releases/download/{tag}"
    if channel == "macos":
        label = "macOS downloads"
        manifest, cask, links = macos(assets, url, version)
    else:
        label = "Android download"
        manifest, links = android(assets, url, version, previous)

    readme = Path("README.md")
    line = f"**{label}** {links}"
    updated = replace_line(readme.read_text(), rf"^\*\*{label}\*\* .*$", line)
    if channel == "macos":
        Path("Casks/beholder.rb").write_text(cask)
    readme.write_text(updated)
    dest.parent.mkdir(exist_ok=True)
    dest.write_text(json.dumps(manifest, indent=2) + "\n")


if __name__ == "__main__":
    update(sys.argv[1], Path(sys.argv[2]))

import base64
import hashlib
import json
import re
import shutil
import unittest
from contextlib import chdir
from pathlib import Path
from tempfile import TemporaryDirectory

from update import update


class ReleaseTest(unittest.TestCase):
    def setUp(self):
        work = Path(self.enterContext(TemporaryDirectory()))
        shutil.copy("README.md", work)
        shutil.copytree("Casks", work / "Casks")
        self.enterContext(chdir(work))
        self.assets = Path("assets")
        self.assets.mkdir()
        self.cask = Path("Casks/beholder.rb")
        self.mac = Path("updates/macos.json")
        self.android = Path("updates/android.json")

    def add_mac(self, arch, version="1.10.0"):
        name = self.assets / f"Beholder_{version}_{arch}"
        Path(f"{name}.dmg").write_bytes(arch.encode())
        Path(f"{name}.app.tar.gz").write_bytes(b"archive")
        Path(f"{name}.app.tar.gz.sig").write_bytes(base64.b64encode(arch.encode()) + b"\n")

    def add_apk(self, version):
        apk = self.assets / f"beholder-{version}.apk"
        apk.write_bytes(b"apk")
        data = {
            "versionName": version,
            "versionCode": 7,
            "size": 3,
            "sha256": hashlib.sha256(b"apk").hexdigest(),
        }
        (self.assets / "beholder-update.json").write_text(json.dumps(data))
        return apk

    def test_legacy_cask_switches_only_after_both_dmgs_are_available(self):
        legacy = re.sub(r'(?m)^  version "[^"]+"$', '  version "1.7.0"', self.cask.read_text())
        legacy = legacy.replace("homebrew-tap/releases/download/macos-v", "beholder/releases/download/v")
        self.cask.write_text(legacy)
        self.add_apk("0.6.1")
        update("android-v0.6.1", self.assets)
        self.assertEqual(self.cask.read_text(), legacy)

        self.add_mac("aarch64", "1.7.1")
        self.add_mac("x64", "1.7.1")
        intel = self.assets / "Beholder_1.7.1_x64.dmg"
        intel.write_bytes(b"")
        with self.assertRaisesRegex(ValueError, "Incomplete release"):
            update("macos-v1.7.1", self.assets)
        self.assertEqual(self.cask.read_text(), legacy)
        self.assertFalse(self.mac.exists())

        intel.write_bytes(b"x64")
        update("macos-v1.7.1", self.assets)
        cask = self.cask.read_text()
        self.assertIn('version "1.7.1"', cask)
        self.assertIn(
            "homebrew-tap/releases/download/macos-v#{version}/Beholder_#{version}_#{arch}.dmg", cask
        )
        self.assertNotIn("beholder/releases/download/", cask)

    def test_independent_channels_and_homebrew_checksums(self):
        self.add_mac("aarch64")
        self.add_mac("x64")
        update("macos-v1.10.0", self.assets)
        cask = self.cask.read_text()
        mac = self.mac.read_text()
        self.assertIn('version "1.10.0"', cask)
        self.assertIn("homebrew-tap/releases/download/macos-v#{version}", cask)
        for arch, platform, field in (
            ("aarch64", "darwin-aarch64", "arm"),
            ("x64", "darwin-x86_64", "intel"),
        ):
            digest = hashlib.sha256(arch.encode()).hexdigest()
            self.assertRegex(cask, rf'{field}: +"{digest}"')
            item = json.loads(mac)["platforms"][platform]
            self.assertEqual(base64.b64decode(item["signature"]), arch.encode())
            self.assertTrue(item["url"].endswith(f"/macos-v1.10.0/Beholder_1.10.0_{arch}.app.tar.gz"))

        self.add_apk("0.6.1")
        update("android-v0.6.1", self.assets)
        self.assertEqual(json.loads(self.android.read_text())["versionCode"], 7)
        self.assertEqual(self.cask.read_text(), cask)
        self.assertEqual(self.mac.read_text(), mac)
        readme = Path("README.md").read_text()
        self.assertIn("/android-v0.6.1/beholder-0.6.1.apk", readme)
        self.assertIn("/macos-v1.10.0/Beholder_1.10.0_x64.dmg", readme)
        update("macos-v1.10.0", self.assets)
        with self.assertRaisesRegex(ValueError, "downgrade"):
            update("macos-v1.9.0", self.assets)
        self.add_apk("0.6.2")
        with self.assertRaisesRegex(ValueError, "versionCode"):
            update("android-v0.6.2", self.assets)

    def test_incomplete_or_mismatched_assets_leave_downloads_untouched(self):
        cask = self.cask.read_text()
        self.add_mac("aarch64")
        with self.assertRaises(FileNotFoundError):
            update("macos-v1.10.0", self.assets)
        self.add_apk("0.6.1").write_bytes(b"bad")
        with self.assertRaisesRegex(ValueError, "does not match"):
            update("android-v0.6.1", self.assets)
        self.assertEqual(self.cask.read_text(), cask)
        self.assertFalse(self.mac.exists())
        self.assertFalse(self.android.exists())

"""Regression checks for stale Xcode/Flutter release settings."""
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from verify_ios_artifact import verify


class IosVersionTest(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = Path(self.directory.name)
        (self.root / 'scripts').mkdir()
        shutil.copy(Path(__file__).with_name('check_ios_version.sh'), self.root / 'scripts')
        (self.root / 'pubspec.yaml').write_text('version: 2.0.3+4\n')

    def check(self, **overrides):
        environment = dict(os.environ, FLUTTER_BUILD_NAME='2.0.3', FLUTTER_BUILD_NUMBER='4',
                           MARKETING_VERSION='2.0.3', CURRENT_PROJECT_VERSION='4',
                           PRODUCT_BUNDLE_IDENTIFIER='dev.sryya.liik')
        environment.update(overrides)
        return subprocess.run(['sh', str(self.root / 'scripts/check_ios_version.sh')],
                              env=environment, capture_output=True, text=True)

    def test_matching_settings_pass(self):
        self.assertEqual(self.check().returncode, 0)

    def test_stale_flutter_build_is_rejected(self):
        self.assertNotEqual(self.check(FLUTTER_BUILD_NUMBER='33').returncode, 0)

    def test_stale_xcode_build_is_rejected(self):
        self.assertNotEqual(self.check(CURRENT_PROJECT_VERSION='33').returncode, 0)

    def test_stale_marketing_version_is_rejected(self):
        self.assertNotEqual(self.check(MARKETING_VERSION='2.0.2').returncode, 0)

    def test_other_app_identity_is_rejected(self):
        self.assertNotEqual(self.check(PRODUCT_BUNDLE_IDENTIFIER='app.bagla').returncode, 0)

    def test_future_releases_use_pubspec_without_hardcoded_version(self):
        (self.root / 'pubspec.yaml').write_text('version: 2.0.4+5\n')
        self.assertEqual(self.check(FLUTTER_BUILD_NAME='2.0.4', FLUTTER_BUILD_NUMBER='5',
                                   MARKETING_VERSION='2.0.4', CURRENT_PROJECT_VERSION='5').returncode, 0)

    def test_exported_ipa_build_rewrite_is_rejected(self):
        with self.assertRaises(ValueError):
            verify({'CFBundleShortVersionString': '2.0.3', 'CFBundleVersion': '34',
                    'CFBundleIdentifier': 'dev.sryya.liik'}, '2.0.3', '4')

    def test_correct_exported_metadata_is_accepted(self):
        verify({'CFBundleShortVersionString': '2.0.3', 'CFBundleVersion': '4',
                'CFBundleIdentifier': 'dev.sryya.liik'}, '2.0.3', '4')


if __name__ == '__main__':
    unittest.main()

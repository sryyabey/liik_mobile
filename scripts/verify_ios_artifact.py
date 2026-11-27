"""Ensure the actual iOS archive and IPA match Liik's canonical release."""
from pathlib import Path
import plistlib
import re
import sys
import zipfile


def verify(info, version, build):
    expected = {'CFBundleShortVersionString': version, 'CFBundleVersion': build,
                'CFBundleIdentifier': 'dev.sryya.liik'}
    for key, value in expected.items():
        if info.get(key) != value:
            raise ValueError(f'{key}: expected {value}, found {info.get(key)}')


def main():
    root = Path(__file__).resolve().parent.parent
    match = re.search(r'^version:\s*(\d+\.\d+\.\d+)\+([1-9]\d*)\s*$',
                      (root / 'pubspec.yaml').read_text(), re.MULTILINE)
    if not match:
        raise ValueError('Invalid release version in pubspec.yaml')
    version, build = match.groups()
    archive = root / 'build/ios/archive/Runner.xcarchive/Products/Applications/Runner.app/Info.plist'
    verify(plistlib.loads(archive.read_bytes()), version, build)
    ipas = list((root / 'build/ios/ipa').glob('*.ipa'))
    if len(ipas) != 1:
        raise ValueError('Expected exactly one exported IPA in build/ios/ipa')
    with zipfile.ZipFile(ipas[0]) as package:
        infos = [name for name in package.namelist()
                 if re.fullmatch(r'Payload/[^/]+\.app/Info\.plist', name)]
        if len(infos) != 1:
            raise ValueError('Expected exactly one main application in IPA')
        verify(plistlib.loads(package.read(infos[0])), version, build)
    print(f'Archive and IPA verified: Liik {version} ({build}) — {ipas[0]}')


if __name__ == '__main__':
    try:
        main()
    except (ValueError, OSError, zipfile.BadZipFile, plistlib.InvalidFileException) as error:
        print(f'error: {error}', file=sys.stderr)
        sys.exit(1)

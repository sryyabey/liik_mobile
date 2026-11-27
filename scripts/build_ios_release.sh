#!/bin/sh
set -eu

release_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$release_root"
if [ "$#" -ne 0 ]; then
    echo 'Usage: sh scripts/build_ios_release.sh (version comes from pubspec.yaml)' >&2
    exit 1
fi
flutter pub get
flutter build ipa --release --export-options-plist=ios/ExportOptions.plist
python3 scripts/verify_ios_artifact.py

#!/bin/sh
set -eu

release_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
release_value=$(awk '/^version:[[:space:]]/ { print $2 }' "$release_root/pubspec.yaml")
if ! printf '%s\n' "$release_value" | LC_ALL=C grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+\+[1-9][0-9]*$'; then
    echo 'error: pubspec.yaml must declare a single version: major.minor.patch+build.' >&2
    exit 1
fi
release_name=${release_value%+*}
release_build=${release_value#*+}

if [ "${FLUTTER_BUILD_NAME:-}" != "$release_name" ] ||
   [ "${FLUTTER_BUILD_NUMBER:-}" != "$release_build" ] ||
   [ "${MARKETING_VERSION:-$release_name}" != "$release_name" ] ||
   [ "${CURRENT_PROJECT_VERSION:-$release_build}" != "$release_build" ]; then
    echo "error: Liik version mismatch. pubspec.yaml requires $release_name ($release_build)." >&2
    echo 'error: Refresh iOS settings: flutter build ios --config-only --release --no-codesign' >&2
    echo 'error: Change pubspec.yaml only; do not override version/build in Xcode or Flutter arguments.' >&2
    exit 1
fi

if [ "${PRODUCT_BUNDLE_IDENTIFIER:-dev.sryya.liik}" != 'dev.sryya.liik' ]; then
    echo 'error: This release configuration belongs to Liik (dev.sryya.liik).' >&2
    exit 1
fi
printf 'Liik version verified: %s (%s)\n' "$release_name" "$release_build"

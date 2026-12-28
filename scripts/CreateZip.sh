#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

VERSION="x.x.x"
ZIP_NAME="EnchantmentDescriptionsButPersian-v$VERSION.zip"

rm -f "$ZIP_NAME"
zip -r "$ZIP_NAME" assets pack.mcmeta pack.png LICENSE README.md

echo "Done: $ROOT_DIR/$ZIP_NAME"

#!/bin/zsh
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v xcodegen >/dev/null 2>&1; then
  echo "XcodeGen is required. Install it with: brew install xcodegen" >&2
  exit 1
fi

if ! command -v xcodebuild >/dev/null 2>&1; then
  echo "This build requires macOS and Xcode." >&2
  exit 1
fi

mkdir -p build
swift scripts/generate-app-icon.swift Assets.xcassets/AppIcon.appiconset/AppIcon.png
xcodegen generate --spec project.yml

xcodebuild \
  -project PizzaLab.xcodeproj \
  -scheme PizzaLab \
  -configuration Release \
  -destination "generic/platform=iOS" \
  -archivePath build/PizzaLab.xcarchive \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  archive

mkdir -p build/Payload
cp -R build/PizzaLab.xcarchive/Products/Applications/PizzaLab.app build/Payload/PizzaLab.app
ditto -c -k --sequesterRsrc --keepParent build/Payload build/PizzaLab-unsigned.ipa
echo "Created: $(pwd)/build/PizzaLab-unsigned.ipa"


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

rm -rf build/PizzaLab.xcarchive build/Payload build/PizzaLab-unsigned.ipa
mkdir -p build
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

APP_PATH="build/PizzaLab.xcarchive/Products/Applications/PizzaLab.app"
if [[ ! -d "$APP_PATH" || ! -f "$APP_PATH/Info.plist" ]]; then
  echo "Archived PizzaLab.app or Info.plist is missing." >&2
  exit 1
fi

EXECUTABLE=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$APP_PATH/Info.plist")
BUNDLE_ID=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$APP_PATH/Info.plist")
if [[ -z "$EXECUTABLE" || ! -f "$APP_PATH/$EXECUTABLE" || "$BUNDLE_ID" != "com.rekinludojad.pizzalab" ]]; then
  echo "Invalid app bundle: executable or expected bundle identifier is missing." >&2
  exit 1
fi

mkdir -p build/Payload
/usr/bin/ditto "$APP_PATH" build/Payload/PizzaLab.app

# IPA must have Payload/PizzaLab.app at the ZIP root, not build/Payload/...
(
  cd build
  /usr/bin/ditto -c -k --sequesterRsrc --keepParent Payload PizzaLab-unsigned.ipa
)

if ! /usr/bin/unzip -Z1 build/PizzaLab-unsigned.ipa | grep -Fxq 'Payload/PizzaLab.app/Info.plist'; then
  echo "IPA validation failed: Payload/PizzaLab.app/Info.plist is not at the archive root." >&2
  /usr/bin/unzip -Z1 build/PizzaLab-unsigned.ipa >&2
  exit 1
fi

if ! /usr/bin/unzip -Z1 build/PizzaLab-unsigned.ipa | grep -Fxq "Payload/PizzaLab.app/$EXECUTABLE"; then
  echo "IPA validation failed: app executable is missing from the archive." >&2
  exit 1
fi

echo "Validated IPA: $(pwd)/build/PizzaLab-unsigned.ipa"
echo "Bundle ID: $BUNDLE_ID"

# Rebuild trigger: use macOS 15 runner and validate archive layout before publishing.

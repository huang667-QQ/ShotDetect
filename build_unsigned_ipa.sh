#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

command -v xcodegen >/dev/null 2>&1 || { echo "先执行: brew install xcodegen"; exit 1; }

rm -rf ShotDetect.xcodeproj build Payload ShotDetect-unsigned.ipa
xcodegen generate

xcodebuild \
  -project ShotDetect.xcodeproj \
  -scheme ShotDetect \
  -configuration Release \
  -sdk iphoneos \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  build

APP_PATH="$(find build/Build/Products/Release-iphoneos -maxdepth 1 -type d -name '*.app' -print -quit)"
[ -d "$APP_PATH" ] || { echo "没找到 .app"; exit 1; }

mkdir -p Payload
cp -R "$APP_PATH" Payload/
zip -qry ShotDetect-unsigned.ipa Payload
rm -rf Payload
ls -lh ShotDetect-unsigned.ipa

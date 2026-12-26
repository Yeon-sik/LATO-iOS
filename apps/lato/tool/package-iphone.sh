#!/usr/bin/env bash
set -euo pipefail

source_app="$(cd "$(dirname "$0")/.." && pwd)"
cd "$source_app"
bundle=com.yeonsik.health.lato
name=Lato
app="build/ios/iphoneos/Runner.app"
plist="$app/Info.plist"
executable="$(plutil -extract CFBundleExecutable raw -o - "$plist")"
[[ "$(plutil -extract CFBundleIdentifier raw -o - "$plist")" == "$bundle" ]]
[[ "$(plutil -extract CFBundleSupportedPlatforms.0 raw -o - "$plist")" == iPhoneOS ]]
[[ -n "$(plutil -extract NSHealthShareUsageDescription raw -o - "$plist")" ]]
[[ "$(/usr/libexec/PlistBuddy -c 'Print :com.apple.developer.healthkit' ios/Runner/Runner.entitlements)" == true ]]
sdk="$(plutil -extract DTSDKName raw -o - "$plist")"
if [[ ! "$sdk" =~ ^iphoneos27([.][0-9]+)*$ ]]; then
  echo "Expected an iOS 27 SDK build, found $sdk" >&2
  exit 1
fi
[[ "$(xcrun lipo -archs "$app/$executable")" == arm64 ]]
xcrun vtool -show-build "$app/$executable" | grep -E '^[[:space:]]*platform[[:space:]]+IOS[[:space:]]*$'
[[ ! -e "$app/_CodeSignature" && ! -e "$app/embedded.mobileprovision" ]]
if codesign --verify "$app" 2>/dev/null; then
  echo 'Expected an unsigned application bundle' >&2
  exit 1
fi

output="$PWD/build/ios-sideload"
mkdir -p "$output"
cp ios/Runner/Runner.entitlements "$output/$name.entitlements"
staging="$(mktemp -d)"
trap 'rm -rf "$staging"' EXIT
mkdir "$staging/Payload"
ditto "$app" "$staging/Payload/Runner.app"
# Preserve the request for re-signers. Apple provisioning is still required.
runner="$staging/Payload/Runner.app"
for framework in "$runner"/Frameworks/*.framework; do
  [[ -d "$framework" ]] || continue
  codesign --force --sign - --timestamp=none "$framework"
done
plutil -convert xml1 -o "$staging/request.plist" ios/Runner/Runner.entitlements
codesign --force --sign - --timestamp=none --entitlements "$staging/request.plist" --generate-entitlement-der "$runner"
codesign --display --entitlements - "$runner" > "$staging/embedded.plist"
[[ "$(/usr/libexec/PlistBuddy -c 'Print :com.apple.developer.healthkit' "$staging/embedded.plist")" == true ]]
ipa="$name-healthkit.ipa"
ditto -c -k --norsrc --keepParent "$staging/Payload" "$output/$ipa"
cd "$output"
unzip -tq "$ipa"
shasum -a 256 "$ipa" > "$ipa.sha256"
shasum -a 256 -c "$ipa.sha256"

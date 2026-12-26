#!/usr/bin/env bash
# Builds every project, installs the apps on a simulator and runs the UI tests in .github/ui-tests against them.
set -euo pipefail
mkdir -p screenshots

# Three builds at a time. A failed one prints its errors and stops the script.
build() {
  if ! xcodebuild -project "$1/$1.xcodeproj" -scheme "$1" -configuration Debug -destination 'generic/platform=iOS Simulator' \
    ARCHS=arm64 CODE_SIGNING_ALLOWED=NO -derivedDataPath "build/$1" -skipMacroValidation build > "build/$1.log" 2>&1; then
    echo "== $1 failed"
    grep -E "error:|warning: .*\.swift" "build/$1.log" | sort -u | head -20
    return 1
  fi
  grep -E "\.swift.*warning:" "build/$1.log" | sort -u || true
  echo "built $1"
}
export -f build
mkdir -p build
ls -d */*.xcodeproj | cut -d/ -f1 | xargs -P 3 -I{} bash -c 'build {}'

# The newest iPhone that is not a foldable.
DEVICE="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
found = [d for r, l in json.load(sys.stdin)["devices"].items() if "iOS" in r for d in l
         if d["name"].startswith("iPhone") and "Duo" not in d["name"]]
print(found[-1]["udid"] if found else "")')"
if [ -z "$DEVICE" ]; then
  RUNTIME="$(xcrun simctl list runtimes available -j | python3 -c '
import json, sys
print([r["identifier"] for r in json.load(sys.stdin)["runtimes"] if r["platform"] == "iOS"][-1])')"
  TYPE="$(xcrun simctl list devicetypes -j | python3 -c '
import json, sys
names = {t["name"]: t["identifier"] for t in json.load(sys.stdin)["devicetypes"]}
print(next(names[n] for n in ("iPhone 17", "iPhone 18", "iPhone 16") if n in names))')"
  DEVICE="$(xcrun simctl create "CI iPhone" "$TYPE" "$RUNTIME")"
fi
xcrun simctl boot "$DEVICE" || true
xcrun simctl bootstatus "$DEVICE" -b > /dev/null
xcrun simctl status_bar "$DEVICE" override --time 9:41 --batteryState charged --batteryLevel 100 --wifiBars 3
# The keyboard explains itself the first time and would cover the apps.
xcrun simctl spawn "$DEVICE" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true

command -v xcodegen > /dev/null || brew install --quiet xcodegen
(cd .github/ui-tests && xcodegen generate --quiet)
run_tests() {
  if ! TEST_RUNNER_SCREENSHOTS="$PWD/screenshots" xcodebuild test "$1:UITests/PlatformTests/testQuickActionApp" \
    -project .github/ui-tests/UITests.xcodeproj -scheme UITests -destination "id=$DEVICE" \
    -derivedDataPath build/ui-tests -resultBundlePath "build/$2.xcresult" CODE_SIGNING_ALLOWED=NO -quiet; then
    xcrun xcresulttool get test-results summary --path "build/$2.xcresult" | grep -E 'failureText|testName'
    exit 1
  fi
}

# The test of the quick actions needs the app's icon on the Home Screen, so it runs before the other apps fill it.
xcrun simctl install "$DEVICE" build/QuickActionApp/Build/Products/Debug-iphonesimulator/QuickActionApp.app
run_tests -only-testing quick-actions

for app in build/*/Build/Products/Debug-iphonesimulator/*.app; do
  xcrun simctl install "$DEVICE" "$app"
done

xcrun simctl privacy "$DEVICE" grant location com.halil.ozel.MapView
xcrun simctl location "$DEVICE" set 41.0256,28.9742

run_tests -skip-testing all-apps

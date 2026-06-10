# NightVeil-iOS

NightVeil-iOS is the standalone iOS scaffold for bringing the Night Veil experience to Apple platforms.

## Current Scope

- SwiftUI app shell
- Home screen state flow aligned with the Android project
- Persisted opacity and running state
- Notification permission abstraction
- Capability abstraction for iOS-specific behavior
- Live Activity and App Intents integration stubs
- Unit tests for platform-agnostic rules

## Important Product Note

The Android app uses a system-wide dimming overlay and foreground service controls.
This repository intentionally starts with an in-app implementation path because the
same system-level behavior is not yet verified as feasible on iOS.

## Structure

```text
NightVeilIOS.xcodeproj
NightVeilIOS/
NightVeilIOSTests/
docs/
```

## Open On macOS

1. Open `NightVeilIOS.xcodeproj` in Xcode.
2. Choose a signing team and bundle identifier if needed.
3. Build and run on an iOS simulator or device.

## What Was Verified Here

- Repository scaffold creation
- Source layout and initial Xcode project structure
- Git initialization, commit, and push flow

## What Was Not Verified Here

- Xcode build success
- Simulator behavior
- Live Activity behavior on device
- App Intents registration on device

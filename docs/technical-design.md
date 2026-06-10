# NightVeil-iOS Technical Design

## Goal

Create a standalone iOS project that can carry the Night Veil behavior model without
assuming Android-only system capabilities exist on iOS.

## Confirmed Android Alignment Targets

- Opacity range: `20...90`
- Default opacity: `50`
- Step size: `10`
- Presets: `30, 50, 65, 80`
- Primary actions: start, stop, grant permission
- Persisted values: last opacity, running state, permission-request marker

## First-Phase iOS Strategy

- Implement app-local dimming behavior rather than promising a system-wide overlay.
- Keep the behavior model reusable and platform-neutral.
- Isolate capability decisions in one service.
- Prepare, but do not over-commit to, Live Activity and App Intents integrations.

## Module Map

- `App`: app bootstrap and dependency wiring
- `Features/Home`: home UI and interaction orchestration
- `Domain`: shared rules and state
- `Persistence`: local storage
- `Services/Permission`: notification permission logic
- `Services/Capability`: iOS capability decisions and user-facing messaging
- `Services/Activity`: Live Activity integration stub
- `Services/Shortcuts`: App Intents shortcut stub
- `NightVeilIOSTests`: rule-level tests

## Risks

- System-wide overlay parity with Android is unverified and likely unavailable.
- Live Activity and App Shortcuts need macOS/Xcode validation.
- This repository is scaffolded on Windows, so Xcode project validity still needs a
  first open-and-build pass on macOS.

## Suggested Next Steps

1. Open the project in Xcode on macOS.
2. Fix any project-format issues if Xcode rewrites the project file.
3. Validate the app shell in simulator.
4. Decide whether iOS scope remains app-local or requires a different product plan.

# FlareBar

A lightweight macOS menu bar application built with Swift and SwiftUI.

---

## Prerequisites

| Tool | Version | Install |
|------|---------|---------|
| macOS | 14.0+ (Sonoma) | System update |
| Xcode | 16.0+ | [Mac App Store](https://apps.apple.com/app/xcode/id497799835) |
| SwiftLint | any | `brew install swiftlint` |
| swift-format | any | `brew install swift-format` |

> **New to the project?** All four prerequisites above are the only setup required.

---

## Build

```bash
xcodebuild build \
  -project FlareBar.xcodeproj \
  -scheme FlareBar \
  -destination "platform=macOS,arch=arm64" \
  -configuration Debug \
  CODE_SIGN_IDENTITY="-" CODE_SIGNING_REQUIRED=NO
```

Or open `FlareBar.xcodeproj` in Xcode and press `⌘B`.

## Run

After building, run from Xcode with `⌘R`, or from the command line:

```bash
open build/Debug/FlareBar.app
```

The app appears in the **menu bar** (top-right of screen). It does not appear
in the Dock — this is intentional (`LSUIElement = true`).

## Test

```bash
xcodebuild test \
  -project FlareBar.xcodeproj \
  -scheme FlareBar \
  -destination "platform=macOS,arch=arm64" \
  -only-testing:FlareBarTests \
  CODE_SIGN_IDENTITY="-" CODE_SIGNING_REQUIRED=NO
```

Or press `⌘U` in Xcode.

## Lint & Format

```bash
# SwiftLint
swiftlint lint --strict

# swift-format (lint only, no changes)
swift-format lint --recursive --strict FlareBar/ FlareBarTests/ FlareBarUITests/

# swift-format (apply formatting)
swift-format format --recursive --in-place FlareBar/ FlareBarTests/ FlareBarUITests/
```

Both tools run automatically as Xcode build phases and in GitHub Actions CI.

---

## Project Structure

```
FlareBar/
├── FlareBar.xcodeproj/         Xcode project (3 targets: app, unit tests, UI tests)
├── FlareBar/
│   ├── App/
│   │   ├── FlareBarApp.swift   @main entry point
│   │   └── AppDelegate.swift   NSStatusItem setup, menu bar wiring
│   ├── Resources/
│   │   ├── Assets.xcassets     App icon + menu bar template image
│   │   └── FlareBar.entitlements  App Sandbox (see docs/entitlements.md)
│   └── Info.plist              LSUIElement = true (no Dock icon)
├── FlareBarTests/              Unit tests (Swift Testing framework)
├── FlareBarUITests/            UI smoke tests (XCUITest)
├── .github/workflows/ci.yml   GitHub Actions: lint → build+test → archive
├── .swiftlint.yml              SwiftLint configuration
├── .swift-format               swift-format configuration
├── project.xcconfig            Shared build settings
├── docs/
│   └── entitlements.md        Entitlement registry (required by constitution)
└── .specify/memory/
    └── constitution.md        Project constitution v1.0.0
```

## Contributing

1. Fork → create branch: `feature/###-short-description`
2. Write tests first (Swift Testing), confirm they fail
3. Implement until tests pass
4. Run `swiftlint lint --strict` and `swift-format lint --recursive --strict FlareBar/` — fix all issues
5. Open a PR to `main`

All PRs must pass CI (lint → build+test → archive) before merge.

See the [project constitution](.specify/memory/constitution.md) for non-negotiable rules.

---

## Architecture Notes

- **No Dock icon**: `LSUIElement = true` in `Info.plist` makes this a menu bar-only app.
- **App Sandbox**: Enabled with minimum entitlements. See `docs/entitlements.md`.
- **Universal Binary**: Builds for arm64 (Apple Silicon) and x86_64 (Intel) simultaneously.
- **Warnings-as-errors**: `SWIFT_TREAT_WARNINGS_AS_ERRORS = YES` — the build fails on any new warning.

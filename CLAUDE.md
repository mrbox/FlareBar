# FlareBar — Agent Guidance

This file gives AI coding agents the context needed to work effectively in this
repository. Read it before making any changes.

## What is FlareBar?

FlareBar is a **macOS menu bar application** — it lives in the system menu bar
(top-right of the screen), not in the Dock. It is built with **Swift + SwiftUI/AppKit**.

## Non-Negotiable Rules (from the constitution)

Full details: `.specify/memory/constitution.md`

1. **Native-only**: Swift + SwiftUI/AppKit. No third-party UI libraries.
2. **Minimal footprint**: Idle CPU < 0.5 %, idle memory < 30 MB, launch < 300 ms.
3. **Test-first**: Write failing tests BEFORE implementation. Red → Green → Refactor.
4. **Warnings-as-errors**: `SWIFT_TREAT_WARNINGS_AS_ERRORS = YES`. Never suppress warnings.
5. **YAGNI**: Do not add features not explicitly requested. No speculative abstractions.
6. **Privacy by default**: Minimum entitlements. Document every new entitlement in `docs/entitlements.md`.
7. **SPM-only dependencies**: No CocoaPods or Carthage. Every new dep requires explicit approval.

## Architecture

```
FlareBarApp.swift   @main entry point — owns the SwiftUI App lifecycle
AppDelegate.swift   NSApplicationDelegate — owns NSStatusItem and the menu bar UI
```

The `Settings { EmptyView() }` scene in `FlareBarApp` is intentional — it
prevents SwiftUI from creating an unwanted window while still satisfying the
requirement that every `App` has at least one `Scene`.

`AppDelegate` creates and retains `NSStatusItem` in `applicationDidFinishLaunching`.
Add new menu bar functionality here or in types owned by `AppDelegate`.

## Common Shell Commands

```bash
# Build
xcodebuild build -project FlareBar.xcodeproj -scheme FlareBar \
  -destination "platform=macOS,arch=arm64" -configuration Debug \
  CODE_SIGN_IDENTITY="-" CODE_SIGNING_REQUIRED=NO

# Test (unit only)
xcodebuild test -project FlareBar.xcodeproj -scheme FlareBar \
  -destination "platform=macOS,arch=arm64" -only-testing:FlareBarTests \
  CODE_SIGN_IDENTITY="-" CODE_SIGNING_REQUIRED=NO

# Lint
swiftlint lint --strict

# Format check
swift-format lint --recursive --strict FlareBar/ FlareBarTests/ FlareBarUITests/

# Format apply
swift-format format --recursive --in-place FlareBar/ FlareBarTests/ FlareBarUITests/
```

## Code Style

- Line length: 120 characters (see `.swiftlint.yml`, `.swift-format`)
- Indentation: 4 spaces
- No force unwraps (`!`) in production code — use `guard let` or `if let`
- No `force_cast` — use `as?` and handle the nil case
- Access control: default to `private`; widen only when needed
- Imports: alphabetically sorted (swift-format enforces this)

## Testing

- **Framework**: Swift Testing (`import Testing`) for unit tests, XCUITest for UI tests
- **Location**: `FlareBarTests/` (unit), `FlareBarUITests/` (UI)
- **Rule**: Tests MUST be written and confirmed failing BEFORE implementation
- **Determinism**: No `sleep()`, no fixed-date assumptions without clock injection
- **Known limitation**: `NSStatusItem` is not in the XCUITest accessibility tree.
  UI tests can verify app launch and activation policy, not menu bar icon interaction.

## File Naming Conventions

- One type per file, filename matches type name
- `*App.swift` — SwiftUI App entry point
- `*Delegate.swift` — delegate implementations
- `*View.swift` — SwiftUI views
- `*Service.swift` — business logic services
- `*Model.swift` — data models

## Adding Dependencies

Before adding any third-party dependency:
1. Verify it is SPM-compatible (has `Package.swift`)
2. Check last commit date (must be within 6 months or explicitly archived-stable)
3. Verify license compatibility
4. Get explicit user approval in the PR description

Do **not** add dependencies speculatively.

## Adding Entitlements

Before adding any entitlement to `FlareBar/Resources/FlareBar.entitlements`:
1. Open a GitHub Issue explaining the need
2. Use the least-privileged entitlement that satisfies the need
3. Get approval from at least one reviewer
4. Document it in `docs/entitlements.md` in the same PR

## Pitfalls to Avoid

- **Dock icon**: Never remove `LSUIElement = true` from `Info.plist`. Without it,
  FlareBar appears in the Dock, which breaks the product contract.
- **Multiple windows**: Do not add a `WindowGroup` scene — it creates a Dock icon
  and shows a window on launch.
- **NSStatusItem leak**: Always remove the status item in `applicationWillTerminate`.
- **Polling**: Never use a tight polling loop. Use `NSBackgroundActivityScheduler`
  or async/await with proper task priorities for background work.
- **Hardcoded colors**: Always use semantic color assets or `NSColor` system colors
  so the app looks correct in both light and dark menu bar appearances.
- **Xcode warnings**: The build is configured to fail on any warning. Fix warnings
  immediately — do not suppress them with `// swiftlint:disable`.

## Active Technologies
- Swift 5.0 (Xcode 16, macOS 14.0+ deployment target) + SwiftUI, AppKit, Security framework, Observation framework (all system) (001-cloudflare-pages-monitor)
- Keychain (API token, account ID), UserDefaults (tracked project names), in-memory (deployment data) (001-cloudflare-pages-monitor)

## Recent Changes
- 001-cloudflare-pages-monitor: Added Swift 5.0 (Xcode 16, macOS 14.0+ deployment target) + SwiftUI, AppKit, Security framework, Observation framework (all system)

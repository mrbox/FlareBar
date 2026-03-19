<!--
SYNC IMPACT REPORT
==================
Version change: (none) → 1.0.0 (initial constitution)
Modified principles: N/A — initial ratification
Added sections:
  - Core Principles (6 principles)
  - macOS Platform Standards
  - Development Workflow & Quality Gates
  - Governance
Removed sections: N/A
Templates reviewed:
  - .specify/templates/plan-template.md ✅ aligned (Constitution Check section present)
  - .specify/templates/spec-template.md ✅ aligned (user stories, acceptance criteria, success criteria)
  - .specify/templates/tasks-template.md ✅ aligned (phase structure, TDD task ordering)
  - .specify/templates/constitution-template.md ✅ superseded by this file
Follow-up TODOs:
  - TODO(RATIFICATION_DATE): Set to today (2026-03-19) as first authoring date; confirm with team if retroactive date needed.
-->

# FlareBar Constitution

## Core Principles

### I. Native macOS Excellence

FlareBar MUST be built using native Apple frameworks (Swift + SwiftUI/AppKit).
Third-party UI libraries are PROHIBITED unless no native equivalent exists and the
addition is approved via the amendment process. Every feature MUST respect Apple's
Human Interface Guidelines (HIG) for menu bar applications: icon sizing (18×18pt
template image), popover behavior, keyboard shortcut registration, and accessibility
APIs (VoiceOver, Dynamic Type where applicable). System integrations (Notification
Center, Spotlight, login items) MUST use the platform-native mechanism, not
workarounds.

**Rationale**: Menu bar apps sit permanently in the user's workspace. Visual or
behavioral inconsistency with macOS erodes trust instantly and signals poor
craftsmanship.

### II. Minimal Footprint (NON-NEGOTIABLE)

The app's idle CPU MUST remain below 0.5 % and idle memory below 30 MB. Background
work MUST use Apple's recommended scheduling APIs (NSBackgroundActivityScheduler,
async/await with task priorities). No polling loops without explicit sleep/backoff.
Launch-to-interactive MUST be under 300 ms on the minimum supported macOS version.
Battery impact on MacBook must be negligible (verified via Xcode Energy Organizer or
Instruments).

**Rationale**: Users leave menu bar apps running indefinitely. A resource-hungry
background agent destroys battery life and user trust.

### III. Test-First Development (NON-NEGOTIABLE)

All new functionality MUST follow the Red–Green–Refactor cycle:
1. Write failing tests (XCTest or Swift Testing framework).
2. Obtain explicit confirmation that tests fail as expected.
3. Implement the minimum code to make tests pass.
4. Refactor under green tests.

Unit tests are REQUIRED for all business logic, data models, and services.
UI interactions MUST have at minimum smoke-level XCUITest coverage for critical
paths (e.g., opening the popover, activating the primary action). Tests MUST be
deterministic — no sleep(), no fixed-date assumptions without clock injection.

**Rationale**: Menu bar apps are often "set-and-forget". Regressions discovered by
users are reputation-damaging; a robust test suite prevents silent breakage during
macOS upgrades.

### IV. Developer Experience First

The project MUST be onboardable in under 5 minutes:
- `README.md` MUST contain: prerequisites, one-command build (`xcodebuild` or
  `swift build`), run instructions, and test command.
- No proprietary tooling or paid accounts required to build locally.
- All secrets and signing identities MUST be injectable via environment variables or
  `.xcconfig` files excluded from version control (`.gitignore` enforced).
- Xcode build warnings MUST be treated as errors (`SWIFT_TREAT_WARNINGS_AS_ERRORS =
  YES` in debug configuration). CI MUST fail on any new warning.
- Code MUST be formatted with `swift-format` (project config committed) and linted
  with `SwiftLint` (`.swiftlint.yml` committed). Both run as Xcode build phases and
  in CI.

**Rationale**: A frictionless dev environment multiplies contribution velocity and
prevents "works on my machine" drift.

### V. Simplicity & Intentional Scope

FlareBar MUST do one thing well before doing many things adequately. Each feature
addition MUST be justified against the core purpose of the app. YAGNI (You Aren't
Gonna Need It) applies strictly: no speculative abstractions, no plugin systems
designed before a second plugin exists, no configurability beyond what a real user
has requested. Complexity MUST be tracked in the plan's Complexity Tracking table
and justified explicitly.

New third-party dependencies MUST meet all of:
- Actively maintained (commit within 6 months or explicitly archived-stable).
- Swift Package Manager compatible (no Cocoapods or Carthage unless unavoidable).
- License compatible with the project's distribution intent.
- Approved in the PR that introduces them.

**Rationale**: Menu bar apps that bloat over time become slow, buggy, and hard to
maintain. Every dependency is a liability.

### VI. Privacy & Security by Default

FlareBar MUST request only the minimum macOS entitlements and permissions required
for declared features. Every permission request MUST include a user-visible purpose
string (NSUsageDescription). Data stored locally MUST use appropriate protection
classes (NSFileProtectionComplete or Keychain for sensitive values). No telemetry or
analytics MUST be collected without explicit, informed user opt-in. Network access,
if any, MUST use URLSession with certificate pinning for sensitive endpoints and
MUST be disclosed in the app's privacy policy stub committed to the repo.

**Rationale**: macOS users are privacy-conscious; violating expectations here is
both an ethical issue and a distribution risk (App Store review, Gatekeeper).

## macOS Platform Standards

- **Minimum macOS version**: MUST be declared in `project.xcconfig` and MUST NOT
  be lowered without a deprecation notice in `CHANGELOG.md`.
- **App Sandbox**: MUST be enabled. Sandbox entitlement exceptions MUST be listed
  and justified in `docs/entitlements.md`.
- **Notarization**: Release builds MUST be notarized before distribution. CI MUST
  include a notarization dry-run check.
- **Universal Binary**: The app MUST ship as a Universal Binary (arm64 + x86_64)
  until Apple Silicon adoption makes x86_64 support explicitly unnecessary (tracked
  by a GitHub issue).
- **Dark/Light Mode**: All UI elements MUST support both appearance modes using
  semantic color assets. Hardcoded hex colors are PROHIBITED.
- **Accessibility**: MUST achieve "Pass" on Accessibility Inspector's audit for the
  main popover view before any release.

## Development Workflow & Quality Gates

### Branch & Review

- All work MUST happen on feature branches (`feature/###-short-name`).
- PRs MUST pass CI (build + tests + lint) before merge.
- At least one reviewer approval is REQUIRED before merge to `main`.
- `main` MUST always be in a releasable state.

### Definition of Done

A task or feature is DONE when:
1. Code compiles without warnings.
2. All tests (unit + integration) pass locally and in CI.
3. SwiftLint and swift-format report no violations.
4. New functionality is covered by tests (written before implementation).
5. Relevant documentation (`README.md`, `CHANGELOG.md`, inline docs) is updated.
6. PR has been reviewed and approved.

### Release Process

- Versions follow `MAJOR.MINOR.PATCH` (Semantic Versioning).
- `CHANGELOG.md` MUST be updated with every release using Keep a Changelog format.
- Release builds MUST be archived and notarized via CI.
- Tags are pushed only after notarization succeeds.

## Governance

This Constitution supersedes all other coding standards, style guides, or verbal
agreements for the FlareBar project. Amendments require:

1. A written proposal (GitHub Issue or PR description) describing the change,
   motivation, and migration plan.
2. Consensus approval (all active contributors, or majority if team > 3).
3. A version bump (per semantic versioning rules above) committed to this file.
4. Update of all affected templates and docs within the same PR.

All PRs and code reviews MUST verify compliance with the principles above.
Complexity exceptions MUST be recorded in the plan's Complexity Tracking table.

The `.specify/memory/constitution.md` file is the authoritative source. If
contradictions exist between this file and any other document, this file wins.

**Version**: 1.0.0 | **Ratified**: 2026-03-19 | **Last Amended**: 2026-03-19

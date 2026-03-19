# Changelog

All notable changes to FlareBar will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-03-19

### Added
- Initial project scaffold: macOS menu bar application skeleton
- App Sandbox entitlements (locked-down baseline)
- SwiftLint (`.swiftlint.yml`) and swift-format (`.swift-format`) configurations
- GitHub Actions CI: lint + format check, build + test, notarization dry-run
- Project constitution at `.specify/memory/constitution.md`
- `CLAUDE.md` agent guidance file
- `docs/entitlements.md` entitlement tracking document
- Universal Binary build configuration (arm64 + x86_64)
- Shared build settings in `project.xcconfig`

[Unreleased]: https://github.com/flarebar/flarebar/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/flarebar/flarebar/releases/tag/v0.1.0

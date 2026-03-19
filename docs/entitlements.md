# FlareBar — Entitlements Registry

All entitlements in `FlareBar/Resources/FlareBar.entitlements` MUST be documented
here with justification before being added to the project.

See the [constitution](.specify/memory/constitution.md) — Section "macOS Platform
Standards" — for the governing policy.

## Active Entitlements

| Entitlement | Value | Justification | Added |
|-------------|-------|---------------|-------|
| `com.apple.security.app-sandbox` | `true` | Required by constitution. Locks the app to the App Sandbox, preventing unauthorized file system and network access. | 2026-03-19 |

## Requesting a New Entitlement

To add a new entitlement:

1. Open a GitHub Issue describing what capability is needed and why.
2. List the least-privileged entitlement that satisfies the need.
3. Get approval from at least one other contributor.
4. Add the entitlement to `FlareBar.entitlements`.
5. Add a row to the table above in the same PR.

## Commonly Needed Entitlements (reference)

| Entitlement | When needed |
|-------------|-------------|
| `com.apple.security.network.client` | Any outbound network request |
| `com.apple.security.network.server` | Listening on a local port |
| `com.apple.security.files.user-selected.read-write` | Opening files via `NSOpenPanel` |
| `com.apple.security.files.downloads.read-write` | Accessing the Downloads folder |
| `com.apple.security.personal-information.calendars` | Reading/writing calendar events |
| `com.apple.security.personal-information.contacts` | Accessing Contacts |
| `com.apple.security.device.microphone` | Audio input |
| `com.apple.security.device.camera` | Camera access |

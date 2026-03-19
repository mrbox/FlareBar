import AppKit

/// Manages the `NSStatusItem` that lives in the macOS menu bar.
///
/// This is the single owner of all menu bar UI. Keep this class focused:
/// routing business logic to dedicated services rather than expanding it.
final class AppDelegate: NSObject, NSApplicationDelegate {

    // MARK: - Private state

    /// The system status item. Retained for the lifetime of the app.
    private var statusItem: NSStatusItem?

    // MARK: - NSApplicationDelegate

    func applicationDidFinishLaunching(_ notification: Notification) {
        setupStatusItem()
    }

    func applicationWillTerminate(_ notification: Notification) {
        // Clean up the status item so macOS can release the slot immediately.
        if let item = statusItem {
            NSStatusBar.system.removeStatusItem(item)
            statusItem = nil
        }
    }

    // MARK: - Private helpers

    private func setupStatusItem() {
        let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)

        // Use the template image from the asset catalog so macOS can tint it
        // correctly in both light and dark menu bar appearances.
        if let button = item.button {
            if let icon = NSImage(named: "MenuBarIcon") {
                icon.isTemplate = true
                button.image = icon
            } else {
                // Fallback: use a system SF Symbol so the app is always visible
                // even when the asset catalog image is missing.
                button.image = NSImage(
                    systemSymbolName: "flame.fill",
                    accessibilityDescription: "FlareBar"
                )
                button.image?.isTemplate = true
            }
            button.toolTip = "FlareBar"
        }

        item.menu = buildMenu()
        statusItem = item
    }

    private func buildMenu() -> NSMenu {
        let menu = NSMenu()

        let quitItem = NSMenuItem(
            title: "Quit FlareBar",
            action: #selector(NSApplication.terminate(_:)),
            keyEquivalent: "q"
        )
        menu.addItem(quitItem)

        return menu
    }
}

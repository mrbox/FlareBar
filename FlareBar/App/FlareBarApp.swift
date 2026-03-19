import SwiftUI

/// Application entry point.
///
/// FlareBar is a menu bar-only application. The ``AppDelegate`` owns the
/// `NSStatusItem` and all menu bar UI. The SwiftUI `Settings` scene with
/// an empty body is required so SwiftUI does not automatically create a
/// main window — menu bar apps must not appear in the Dock.
@main
struct FlareBarApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        // A Settings scene with EmptyView prevents SwiftUI from creating
        // an unwanted main window while still satisfying the requirement
        // that every SwiftUI App has at least one Scene.
        Settings {
            EmptyView()
        }
    }
}

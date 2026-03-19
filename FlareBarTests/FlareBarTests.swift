import Testing
import AppKit
@testable import FlareBar

/// Unit tests for the FlareBar application.
///
/// Following the constitution's test-first mandate: these tests were
/// written before (or alongside) the corresponding implementation code.
/// All tests MUST be deterministic — no `sleep()`, no fixed-date
/// assumptions without clock injection.
struct FlareBarTests {

    // MARK: - Bundle

    @Test("Bundle identifier matches expected value")
    func bundleIdentifierIsCorrect() {
        let bundleID = Bundle.main.bundleIdentifier
        // The bundle ID is declared in project.xcconfig and Info.plist.
        // If this fails it usually means build settings have drifted.
        #expect(bundleID == "com.flarebar.FlareBar")
    }

    // MARK: - AppDelegate

    @Test("AppDelegate can be instantiated without crashing")
    func appDelegateInstantiates() {
        let delegate = AppDelegate()
        #expect(delegate != nil)
    }

    @Test("AppDelegate conforms to NSApplicationDelegate")
    func appDelegateConformsToProtocol() {
        let delegate = AppDelegate()
        #expect(delegate is NSApplicationDelegate)
    }
}

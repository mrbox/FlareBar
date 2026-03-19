import XCTest

/// Smoke-level UI tests for FlareBar.
///
/// **Important limitation**: `NSStatusItem` lives outside the normal
/// accessibility hierarchy, so XCUITest cannot directly interact with the
/// menu bar icon. These tests verify that the app launches cleanly and
/// does not crash on startup. More granular interaction tests require
/// additional accessibility setup or private APIs, tracked in GitHub Issues.
final class FlareBarUITests: XCTestCase {

    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
    }

    override func tearDownWithError() throws {
        app.terminate()
        app = nil
    }

    // MARK: - Launch

    func testAppLaunchesWithoutCrashing() throws {
        app.launch()
        // Give the app a moment to set up the status item.
        let launched = app.wait(for: .runningForeground, timeout: 5)
        XCTAssertTrue(launched, "App should reach runningForeground state within 5 seconds")
    }

    func testAppHasNoDockIcon() throws {
        app.launch()
        _ = app.wait(for: .runningForeground, timeout: 5)
        // LSUIElement = true means the app should not appear as an element
        // in the macOS Dock. Verify the activation policy reflects this.
        XCTAssertEqual(
            NSApp.activationPolicy(),
            .accessory,
            "FlareBar must use .accessory activation policy (no Dock icon)"
        )
    }
}

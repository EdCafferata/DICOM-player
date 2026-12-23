import XCTest

/// Rooktest: start de app en loop de drie tabs langs. Vangt crashes bij opstart en bij het openen van een tab.
final class SmokeUITests: XCTestCase {
    override func setUp() {
        super.setUp()
        continueAfterFailure = false
    }

    func testAppStartEnAlleTabsOpenen() {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(nl)", "-AppleLocale", "nl_NL"]
        app.launch()

        for naam in ["Leren", "Over", "Scans"] {
            // Niet via tabBars: op iPad staat de tabbalk bovenaan en heet hij anders.
            let tab = app.buttons[naam].firstMatch
            XCTAssertTrue(tab.waitForExistence(timeout: 30), "Tab \(naam) niet gevonden")
            tab.tap()
            XCTAssertTrue(tab.wait(for: \.isSelected, toEqual: true, timeout: 10), "Tab \(naam) opent niet")
        }
        XCTAssertEqual(app.state, .runningForeground)
    }
}

import XCTest

/// Opens an installed app by the name of its folder and saves screenshots for the README.
@MainActor
class AppTestCase: XCTestCase {
    private(set) var app: XCUIApplication!

    override func setUp() async throws {
        continueAfterFailure = false
    }

    /// Keeps a picture of the screen where a test failed. Closes the app, so its keyboard doesn't stay for the next one.
    override func tearDown() async throws {
        if let testRun, testRun.totalFailureCount > 0 {
            try screenshot("failed-" + testRun.test.name.filter(\.isLetter))
        }
        app?.terminate()
    }

    /// Launches the app and waits for a text on its first screen.
    func open(_ name: String, expecting text: String, file: StaticString = #filePath, line: UInt = #line) {
        app = XCUIApplication(bundleIdentifier: "com.halil.ozel.\(name)")
        app.launchArguments = ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"]
        app.launch()
        expect(text, file: file, line: line)
    }

    /// Waits for an element whose label contains the text.
    func expect(_ text: String, timeout: TimeInterval = 15, file: StaticString = #filePath, line: UInt = #line) {
        let element = app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS %@", text)).firstMatch
        XCTAssertTrue(element.waitForExistence(timeout: timeout), "\"\(text)\" is not on the screen", file: file, line: line)
    }

    func tap(_ button: String) {
        app.buttons[button].firstMatch.tap()
    }

    func type(_ text: String, in field: String) {
        app.textFields[field].firstMatch.tap()
        app.textFields[field].firstMatch.typeText(text)
    }

    func screenshot(_ name: String) throws {
        guard let folder = ProcessInfo.processInfo.environment["SCREENSHOTS"] else { return }
        // Animations of the last tap end first.
        Thread.sleep(forTimeInterval: 1)
        let url = URL(fileURLWithPath: folder).appendingPathComponent("\(name).png")
        try XCUIScreen.main.screenshot().pngRepresentation.write(to: url)
    }
}

import XCTest

final class DataAndWebTests: AppTestCase {
    func testCoreDataExample() throws {
        open("CoreDataExample", expecting: "No cities yet")
        for (city, country) in [("Istanbul", "Türkiye"), ("Kyoto", "Japan")] {
            app.navigationBars.buttons["Add"].tap()
            type(city, in: "City")
            type(country, in: "Country")
            app.navigationBars.buttons["Save"].tap()
            expect(country)
        }
        app.terminate()
        app.launch()
        expect("Kyoto")
        try screenshot("CoreDataExample")
        app.cells.containing(.staticText, identifier: "Kyoto").firstMatch.swipeLeft()
        app.buttons["Delete"].tap()
        XCTAssertTrue(app.staticTexts["Kyoto"].waitForNonExistence(timeout: 5))
    }

    func testDownloadingWebContent() throws {
        open("DownloadingWebContent", expecting: "swift.org")
        try screenshot("DownloadingWebContent")
    }

    func testJsonApiApp() throws {
        open("JsonApiApp", expecting: "EUR")
        try screenshot("JsonApiApp")
    }

    func testMVCApp() throws {
        open("MVCApp", expecting: "Selling")
        try screenshot("MVCApp")
    }

    func testMVVMApp() throws {
        open("MVVMApp", expecting: "1 USD")
        app.steppers.buttons["Increment"].tap()
        expect("2 USD")
        expect("85.90")
        try screenshot("MVVMApp")
    }

    func testUserDefaultsApp() throws {
        open("UserDefaultsApp", expecting: "No number saved")
        type("42", in: "What's your number?")
        tap("Save")
        expect("Your number is 42")
        app.terminate()
        app.launch()
        expect("Your number is 42")
        try screenshot("UserDefaultsApp")
        tap("Delete")
        expect("No number saved")
    }

    func testWebContentApp() throws {
        open("WebContentApp", expecting: "This page is a file")
        tap("Count")
        expect("The list has 3 items")
        try screenshot("WebContentApp")
    }

    func testWebImageApp() throws {
        open("WebImageApp", expecting: "From the web")
        try screenshot("WebImageApp")
        app.terminate()
        app.launch()
        expect("From the disk")
    }

    func testWebViewApp() throws {
        open("WebViewApp", expecting: "Swift.org")
        try screenshot("WebViewApp")
    }

    func testWebViewExample() throws {
        open("WebViewExample", expecting: "Browser")
        let field = app.textFields.firstMatch
        field.tap()
        if app.buttons["Clear text"].exists { app.buttons["Clear text"].tap() }
        field.typeText("www.swift.org\n")
        expect("Swift.org", timeout: 30)
        try screenshot("WebViewExample")
    }
}

import XCTest

final class ListTests: AppTestCase {
    func testCollectionViewApp() throws {
        open("CollectionViewApp", expecting: "Symbols")
        XCTAssertGreaterThan(app.collectionViews.cells.count, 11)
        try screenshot("CollectionViewApp")
        tap("Shuffle")
    }

    func testCollectionViewApplication() throws {
        open("CollectionViewApplication", expecting: "Galata Tower")
        Thread.sleep(forTimeInterval: 10) // Apple Maps draws the pictures.
        try screenshot("CollectionViewApplication")
        app.collectionViews.cells.element(boundBy: 1).tap()
        XCTAssertTrue(app.navigationBars["Maiden's Tower"].waitForExistence(timeout: 5))
    }

    func testCollectionViewExample() throws {
        open("CollectionViewExample", expecting: "Tap a picture")
        app.collectionViews.cells.element(boundBy: 1).tap()
        expect("Earth")
        try screenshot("CollectionViewExample")
    }

    func testTableApp() throws {
        open("TableApp", expecting: "Halil")
        expect("Offline")
        try screenshot("TableApp")
    }

    func testTableViewApp() throws {
        open("TableViewApp", expecting: "Earth")
        try screenshot("TableViewApp")
    }

    func testTableViewExample() throws {
        open("TableViewExample", expecting: "Galatasaray")
        app.staticTexts["Fenerbahçe"].tap()
        expect("Founded in 1907")
        try screenshot("TableViewExample")
    }

    func testTableViewSearch() throws {
        open("TableViewSearch", expecting: "Adana")
        app.searchFields.firstMatch.tap()
        app.searchFields.firstMatch.typeText("is")
        expect("Eskişehir")
        XCTAssertFalse(app.staticTexts["Adana"].exists)
        try screenshot("TableViewSearch")
        app.searchFields.firstMatch.typeText("xyz")
        expect("No results for")
    }

    func testToDoList() throws {
        open("ToDoList", expecting: "To Do List")
        for item in ["Buy milk", "Water the plants", "Call mom"] {
            app.navigationBars.buttons["Add"].tap()
            app.alerts.textFields.firstMatch.typeText(item)
            app.alerts.buttons["Add"].tap()
            expect(item)
        }
        app.staticTexts["Buy milk"].tap()
        try screenshot("ToDoList")

        app.terminate()
        app.launch()
        expect("Water the plants")
        app.staticTexts["Call mom"].swipeLeft()
        app.buttons["Delete"].tap()
        XCTAssertTrue(app.staticTexts["Call mom"].waitForNonExistence(timeout: 5))
    }
}

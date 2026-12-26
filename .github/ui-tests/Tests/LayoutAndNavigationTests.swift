import XCTest

final class LayoutAndNavigationTests: AppTestCase {
    override func tearDown() async throws {
        XCUIDevice.shared.orientation = .portrait
    }

    func testAutoLayout() throws {
        open("AutoLayout", expecting: "Join us today")
        try screenshot("AutoLayout")
    }

    func testAutoLayoutExample() throws {
        open("AutoLayoutExample", expecting: "Steve Jobs")
        tap("Next quote")
        expect("connect the dots")
        try screenshot("AutoLayoutExample")
        XCUIDevice.shared.orientation = .landscapeLeft
        expect("Steve Jobs")
        try screenshot("AutoLayoutExample-landscape")
    }

    func testAutoLayoutProgrammatic() throws {
        open("AutoLayoutProgrammatic", expecting: "Change size")
        try screenshot("AutoLayoutProgrammatic")
        tap("Change size")
    }

    func testDelegateDataSaved() throws {
        open("DelegateDataSaved", expecting: "Which team")
        tap("Choose a team")
        expect("Beşiktaş")
        try screenshot("DelegateDataSaved")
        tap("Trabzonspor")
        XCTAssertTrue(app.staticTexts["Trabzonspor"].waitForExistence(timeout: 5))
    }

    func testMultipleViewControllers() throws {
        open("MultipleViewControllers", expecting: "First screen")
        tap("Go")
        expect("Second screen")
        try screenshot("MultipleViewControllers")
        tap("Return")
        expect("First screen")
    }

    func testNavigationBar() throws {
        open("NavigationBar", expecting: "own colors")
        app.navigationBars.buttons.firstMatch.tap()
        expect("You tapped the button")
        try screenshot("NavigationBar")
    }

    func testNavigationMenuApp() throws {
        open("NavigationMenuApp", expecting: "Home")
        tap("Menu")
        try screenshot("NavigationMenuApp")
        tap("Messages")
        XCTAssertTrue(app.staticTexts["Messages"].waitForExistence(timeout: 5))
    }

    func testNotificationCenter() throws {
        open("NotificationCenter", expecting: "Which team")
        try screenshot("NotificationCenter")
        tap("Choose a team")
        tap("Fenerbahçe")
        XCTAssertTrue(app.staticTexts["Fenerbahçe"].waitForExistence(timeout: 5))
    }

    func testSegues() throws {
        open("Segues", expecting: "Next screen")
        tap("Next screen")
        expect("Enter your name first")
        type("Halil", in: "Your name")
        tap("Next screen")
        expect("Hello, Halil!")
        try screenshot("Segues")
        tap("Back to the first")
        expect("Welcome back, Halil")
    }

    func testSwitchScreens() throws {
        open("SwitchScreens", expecting: "Second screen")
        tap("Third screen")
        expect("Close")
        try screenshot("SwitchScreens")
        tap("Close")
        tap("Second screen")
        expect("Close")
    }

    func testTabBarApp() throws {
        open("TabBarApp", expecting: "Home screen")
        try screenshot("TabBarApp")
        app.tabBars.buttons["Likes"].tap()
        expect("Likes screen")
    }

    func testTabExample() throws {
        open("TabExample", expecting: "10 points")
        tap("Vote up")
        expect("11 points")
        try screenshot("TabExample")
        app.tabBars.buttons["Profile"].tap()
        expect("Halil Özel")
    }

    func testUIViewControllerLifecycle() throws {
        open("UIViewControllerLifecycle", expecting: "viewDidLoad")
        tap("Next screen")
        app.navigationBars.buttons.firstMatch.tap()
        expect("viewDidDisappear")
        try screenshot("UIViewControllerLifecycle")
    }

    func testViewControllerApp() throws {
        open("ViewControllerApp", expecting: "Screen 1")
        tap("Next screen")
        expect("Screen 2")
        tap("Next screen")
        expect("Screen 3")
        try screenshot("ViewControllerApp")
        tap("Back to the first")
        expect("Screen 1")
    }
}

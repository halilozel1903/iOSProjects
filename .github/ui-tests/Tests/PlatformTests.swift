import XCTest

final class PlatformTests: AppTestCase {
    /// The simulator can't recognize speech on every machine, so this checks only that the app opens.
    func testAudioSpeechRecognition() throws {
        open("AudioSpeechRecognition", expecting: "Transcribe")
        try screenshot("AudioSpeechRecognition")
    }

    func testControllingTheKeyboard() throws {
        open("ControllingTheKeyboard", expecting: "Close keyboard")
        type("Hello", in: "Write something")
        try screenshot("ControllingTheKeyboard")
        tap("Close keyboard")
        XCTAssertTrue(app.keyboards.firstMatch.waitForNonExistence(timeout: 5))
    }

    func testCustomKeyboardApp() throws {
        open("CustomKeyboardApp", expecting: "Add New Keyboard")
        try screenshot("CustomKeyboardApp")
    }

    func testGestureRecognizer() throws {
        open("GestureRecognizer", expecting: "Strawberry")
        try screenshot("GestureRecognizer")
        app.buttons["Strawberry"].tap()
        expect("Green plum")
    }

    func testIntelligentImage() throws {
        open("IntelligentImage", expecting: "%")
        try screenshot("IntelligentImage")
    }

    func testKeyboardForm() throws {
        open("KeyboardForm", expecting: "Send")
        app.textFields["First name"].tap()
        app.typeText("Ada\n")
        app.typeText("Lovelace\n")
        try screenshot("KeyboardForm")
        app.typeText("ada@example.com\n")
        expect("Thank you, Ada")
    }

    func testLanguageApp() throws {
        open("LanguageApp", expecting: "Hello!")
        tap("Türkçe")
        expect("Merhaba!")
        try screenshot("LanguageApp")
    }

    func testMapApp() throws {
        open("MapApp", expecting: "Istanbul")
        app.maps.firstMatch.coordinate(withNormalizedOffset: CGVector(dx: 0.7, dy: 0.35)).press(forDuration: 1.2)
        expect("New pin")
        // The map loads its tiles from the network.
        Thread.sleep(forTimeInterval: 5)
        try screenshot("MapApp")
    }

    func testMapView() throws {
        open("MapView", expecting: "No places yet")
        app.navigationBars.buttons["Add"].tap()
        expect("Long press to add")
        Thread.sleep(forTimeInterval: 5)
        app.maps.firstMatch.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.4)).press(forDuration: 1.2)
        app.alerts.textFields["Name"].typeText("Galata")
        app.alerts.buttons["Save"].tap()
        XCTAssertTrue(app.navigationBars["Places"].waitForExistence(timeout: 5))
        app.staticTexts["Galata"].tap()
        XCTAssertTrue(app.navigationBars["Galata"].waitForExistence(timeout: 5))
        Thread.sleep(forTimeInterval: 5)
        try screenshot("MapView")
    }

    func testMessageApp() throws {
        open("MessageApp", expecting: "Send a message with MessageApp")
        type("See you at nine\n", in: "Message")
        expect("See you at nine")
        try screenshot("MessageApp")
    }

    /// Opens the app from the menu of its icon on the Home Screen.
    func testQuickActionApp() throws {
        open("QuickActionApp", expecting: "touch and hold")
        // The second press goes to the first page.
        for _ in 1...2 {
            XCUIDevice.shared.press(.home)
            sleep(2)
        }
        let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        let icon = springboard.icons["QuickActionApp"].firstMatch
        XCTAssertTrue(icon.waitForExistence(timeout: 10))
        for _ in 0..<6 where !icon.isHittable { springboard.swipeLeft() }
        icon.press(forDuration: 1.5)
        XCTAssertTrue(springboard.buttons["Favorites"].waitForExistence(timeout: 5))
        try screenshot("QuickActionApp")
        springboard.buttons["Favorites"].tap()
        expect("You opened the app with Favorites.")
    }

    func testSpeechApp() throws {
        open("SpeechApp", expecting: "Tap the button")
        try screenshot("SpeechApp")
    }

    func testSpeechRecognition() throws {
        open("SpeechRecognition", expecting: "Read aloud")
        tap("Read aloud")
        try screenshot("SpeechRecognition")
        // A simulator without sound can skip the text, so only the end is certain.
        expect("Read aloud", timeout: 60)
    }

    func testSwiftPackageApp() throws {
        open("SwiftPackageApp", expecting: "Ready")
        tap("Load")
        expect("Loading")
        expect("Loaded")
        try screenshot("SwiftPackageApp")
    }

    func testSwipeAndShakeApp() throws {
        open("SwipeAndShakeApp", expecting: "Swipe left or right")
        app.swipeLeft()
        expect("Swiped left")
        try screenshot("SwipeAndShakeApp")
        app.swipeRight()
        expect("Swiped right")
    }

    func testSwipeGestureRecognizer() throws {
        open("SwipeGestureRecognizer", expecting: "Swipe over the card")
        let card = app.otherElements["card"]
        card.swipeUp()
        expect("Swiped up")
        card.swipeLeft()
        expect("Swiped left")
        card.swipeRight()
        expect("Swiped right")
        try screenshot("SwipeGestureRecognizer")
    }

    func testTouchID() throws {
        open("TouchID", expecting: "Check")
        try screenshot("TouchID")
        tap("Check")
        XCTAssertTrue(app.staticTexts["Not checked yet"].waitForNonExistence(timeout: 10))
    }

    func testTouchIDApp() throws {
        open("TouchIDApp", expecting: "Show the pictures")
        try screenshot("TouchIDApp")
        tap("Show the pictures")
    }
}

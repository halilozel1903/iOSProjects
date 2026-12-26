import XCTest

final class BasicsTests: AppTestCase {
    func testAlertProject() throws {
        open("AlertProject", expecting: "Sign up")
        tap("Sign up")
        expect("Enter a username.")
        try screenshot("AlertProject")
        tap("OK")
        tap("Alert with choices")
        tap("Second")
        expect("You picked Second")
    }

    func testAlertViewApp() throws {
        open("AlertViewApp", expecting: "Nothing picked yet")
        tap("Show action sheet")
        expect("Delete the photo?")
        try screenshot("AlertViewApp")
        tap("Delete")
        expect("You picked Delete")
    }

    func testAnimations() throws {
        open("Animations", expecting: "Start animation")
        tap("Start animation")
        expect("Stop animation")
        try screenshot("Animations")
        tap("Stop animation")
        tap("Slide in")
        tap("Grow")
        tap("Fade in")
        expect("Start animation")
    }

    func testBombTimer() throws {
        open("BombTimer", expecting: "10")
        tap("+10")
        expect("20")
        tap("-10")
        tap("Start")
        expect("Pause")
        Thread.sleep(forTimeInterval: 2)
        tap("Pause")
        XCTAssertFalse(app.staticTexts["10"].exists, "The timer doesn't run")
        try screenshot("BombTimer")
        tap("-10")
        expect("0")
        XCTAssertFalse(app.buttons["Start"].isEnabled)
        tap("Reset")
        XCTAssertTrue(app.buttons["Start"].isEnabled)
    }

    func testCalculator() throws {
        open("Calculator", expecting: "AC")
        let display = app.staticTexts["display"]
        func press(_ keys: String...) { keys.forEach(tap) }
        press("7", "÷", "0", "=")
        XCTAssertEqual(display.label, "Error")
        press("AC", ".", "1", "+", ".", "2", "=")
        XCTAssertEqual(display.label, "0.3")
        press("5", "−", "−", "8", "=")
        XCTAssertEqual(display.label, "-3")
        press("+/-", "×", "4", "+", "1", "0", "=")
        XCTAssertEqual(display.label, "22")
        press("%")
        XCTAssertEqual(display.label, "0.22")
        press("AC", "1", "2", "3", "4", ".", "5", "×", "2", "=")
        XCTAssertEqual(display.label, "2469")
        try screenshot("Calculator")
    }

    func testColors() throws {
        open("Colors", expecting: "Orange")
        try screenshot("Colors")
        tap("Blue")
    }

    func testDatePickerViewApp() throws {
        open("DatePickerViewApp", expecting: "Date Picker")
        app.textFields.firstMatch.tap()
        app.pickerWheels.allElementsBoundByIndex.last?.adjust(toPickerWheelValue: "2000")
        expect("years old")
        try screenshot("DatePickerViewApp")
        tap("Done")
        XCTAssertEqual(app.pickerWheels.count, 0)
    }

    func testFindMyAge() throws {
        open("FindMyAge", expecting: "Find my age")
        tap("Find my age")
        expect("Enter a year between")
        type("1990", in: "Year of birth")
        tap("Find my age")
        expect("years old")
        try screenshot("FindMyAge")
    }

    func testFindPrimeNumber() throws {
        open("FindPrimeNumber", expecting: "Is it a prime number?")
        type("91", in: "Enter a number")
        tap("Is it a prime number?")
        expect("91 is not a prime number. It is 7 × 13.")
        try screenshot("FindPrimeNumber")
        app.textFields.firstMatch.tap()
        app.textFields.firstMatch.typeText(XCUIKeyboardKey.delete.rawValue + "7")
        tap("Is it a prime number?")
        expect("97 is a prime number")
    }

    func testImages() throws {
        open("Images", expecting: "Türkiye")
        try screenshot("Images")
        tap("Change")
        expect("Azerbaijan")
    }

    func testLaunchScreen() throws {
        open("LaunchScreen", expecting: "Close the app")
        try screenshot("LaunchScreen")
    }

    func testPickerViewApp() throws {
        open("PickerViewApp", expecting: "Ankara, Türkiye")
        app.pickerWheels.element(boundBy: 0).adjust(toPickerWheelValue: "Japan")
        expect("Kyoto, Japan")
        app.pickerWheels.element(boundBy: 1).adjust(toPickerWheelValue: "Tokyo")
        expect("Tokyo, Japan")
        try screenshot("PickerViewApp")
        app.pickerWheels.element(boundBy: 0).adjust(toPickerWheelValue: "Germany")
        expect("Berlin, Germany")
    }

    func testStopwatchApp() throws {
        open("StopwatchApp", expecting: "00:00.00")
        tap("Start")
        Thread.sleep(forTimeInterval: 1)
        tap("Lap")
        Thread.sleep(forTimeInterval: 1)
        tap("Lap")
        tap("Stop")
        expect("Lap 2")
        try screenshot("StopwatchApp")
        tap("Reset")
        expect("00:00.00")
    }

    func testTimesTableApp() throws {
        open("TimesTableApp", expecting: "20 × 7 = 140")
        try screenshot("TimesTableApp")
        app.sliders.firstMatch.adjust(toNormalizedSliderPosition: 1)
        expect("1 × 20 = 20")
    }

    func testToolbar() throws {
        open("Toolbar", expecting: "Nothing is loading")
        tap("Load")
        expect("Loading 3", timeout: 8)
        tap("Stop")
        expect("Stopped at")
        try screenshot("Toolbar")
    }
}

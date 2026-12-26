import Foundation

/// Works like the calculator of a phone: `2 + 3 × 4 =` is worked out from left to right.
struct Calculator {
    private(set) var display = "0"
    private var first: Decimal?
    private var operation: String?
    private var startsNewNumber = true

    mutating func press(_ key: String) {
        switch key {
        case "0"..."9" where key.count == 1: enter(digit: key)
        case ".": enterPoint()
        case "AC": self = Calculator()
        case "+/-": change { -$0 }
        case "%": change { $0 / 100 }
        case "=": calculate()
        default: choose(key)
        }
    }

    private var number: Decimal? {
        Decimal(string: display, locale: Locale(identifier: "en_US_POSIX"))
    }

    private mutating func enter(digit: String) {
        display = startsNewNumber || display == "0" ? digit : display + digit
        startsNewNumber = false
    }

    private mutating func enterPoint() {
        if startsNewNumber {
            display = "0."
            startsNewNumber = false
        } else if !display.contains(".") {
            display += "."
        }
    }

    private mutating func change(_ transform: (Decimal) -> Decimal) {
        guard let number else { return }
        display = Self.text(transform(number))
    }

    private mutating func choose(_ newOperation: String) {
        // 2 + 3 + shows 5 before the next number is entered.
        if !startsNewNumber { calculate() }
        first = number
        operation = newOperation
        startsNewNumber = true
    }

    private mutating func calculate() {
        startsNewNumber = true
        guard let first, let operation, let second = number else { return }
        self.first = nil
        self.operation = nil
        switch operation {
        case "+": display = Self.text(first + second)
        case "−": display = Self.text(first - second)
        case "×": display = Self.text(first * second)
        default: display = second == 0 ? "Error" : Self.text(first / second)
        }
    }

    /// `Decimal` calculates like people do, so 0.1 + 0.2 is 0.3. Nine digits after the point are enough.
    private static func text(_ value: Decimal) -> String {
        var value = value
        var rounded = Decimal()
        NSDecimalRound(&rounded, &value, 9, .plain)
        return "\(rounded)"
    }
}

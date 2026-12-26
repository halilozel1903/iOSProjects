import Foundation

/// The view model. It turns the model into texts and has no UIKit code, so it can be tested without a screen.
@MainActor
final class CurrencyViewModel {
    /// Called with the new state after each change.
    var onChange: (() -> Void)?

    var amount = 1.0 {
        didSet { onChange?() }
    }

    private let currency: Currency

    init(currency: Currency) {
        self.currency = currency
    }

    var title: String { currency.name }
    var amountText: String { "\(amount.formatted()) \(currency.code)" }
    var buyingText: String { "Buying: \((currency.buying * amount).formatted(.currency(code: "TRY")))" }
    var sellingText: String { "Selling: \((currency.selling * amount).formatted(.currency(code: "TRY")))" }
}

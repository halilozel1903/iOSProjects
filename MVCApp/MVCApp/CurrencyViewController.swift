import UIKit

/// The controller. It takes the values of the model and puts them in the view.
final class CurrencyViewController: UIViewController {
    private let currency: Currency
    private let currencyView = CurrencyView()

    init(currency: Currency) {
        self.currency = currency
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func loadView() {
        view = currencyView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "MVC"
        navigationItem.prompt = "Example prices"
        currencyView.nameLabel.text = currency.name
        currencyView.codeLabel.text = currency.code
        currencyView.buyingLabel.text = "Buying: \(currency.buying.formatted(.currency(code: "TRY")))"
        currencyView.sellingLabel.text = "Selling: \(currency.selling.formatted(.currency(code: "TRY")))"
    }
}

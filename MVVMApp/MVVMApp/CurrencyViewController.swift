import UIKit

/// The view. It shows the texts of the view model and tells it what the user does.
final class CurrencyViewController: UIViewController {
    private let viewModel: CurrencyViewModel

    private let amountLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let buyingLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let sellingLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let stepper: UIStepper = {
        let stepper = UIStepper()
        stepper.minimumValue = 1
        stepper.maximumValue = 1000
        return stepper
    }()

    init(viewModel: CurrencyViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "MVVM"
        view.backgroundColor = .systemBackground
        navigationItem.prompt = "Example prices"
        let stack = UIStackView(arrangedSubviews: [amountLabel, buyingLabel, sellingLabel, stepper])
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        stepper.addAction(UIAction { [unowned self] _ in viewModel.amount = stepper.value }, for: .valueChanged)
        viewModel.onChange = { [weak self] in self?.update() }
        update()
    }

    private func update() {
        navigationItem.title = viewModel.title
        amountLabel.text = viewModel.amountText
        buyingLabel.text = viewModel.buyingText
        sellingLabel.text = viewModel.sellingText
    }
}

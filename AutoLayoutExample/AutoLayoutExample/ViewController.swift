import UIKit

/// An icon and a text in a stack view that stands upright in portrait and lies down in landscape.
final class ViewController: UIViewController {

    private let quotes = [
        "Your time is limited, so don't waste it living someone else's life.",
        "You can't connect the dots looking forward; you can only connect them looking backwards.",
        "Stay hungry. Stay foolish.",
    ]
    private var index = 0

    private let iconView: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "quote.opening"))
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Steve Jobs"
        label.font = .preferredFont(forTextStyle: .title1)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let quoteLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var nextButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Next quote") { [unowned self] _ in showNextQuote() }
    )

    private let mainStack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Adaptive layout"
        view.backgroundColor = .systemBackground
        quoteLabel.text = quotes[index]
        let stack = UIStackView(arrangedSubviews: [nameLabel, quoteLabel, nextButton])
        stack.axis = .vertical
        stack.spacing = 20
        mainStack.addArrangedSubview(iconView)
        mainStack.addArrangedSubview(stack)
        mainStack.spacing = 24
        mainStack.alignment = .center
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(mainStack)
        NSLayoutConstraint.activate([
            mainStack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            mainStack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            mainStack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        iconView.heightAnchor.constraint(equalToConstant: 160).isActive = true
        updateAxis()
        registerForTraitChanges([UITraitVerticalSizeClass.self]) { (self: Self, _) in self.updateAxis() }
    }

    private func updateAxis() {
        mainStack.axis = traitCollection.verticalSizeClass == .compact ? .horizontal : .vertical
    }

    private func showNextQuote() {
        index = (index + 1) % quotes.count
        UIView.transition(with: quoteLabel, duration: 0.3, options: .transitionCrossDissolve) {
            self.quoteLabel.text = self.quotes[self.index]
        }
    }
}

import UIKit

/// The keys and the display. The arithmetic is in `Calculator`.
final class ViewController: UIViewController {

    private let rows = [
        ["AC", "+/-", "%", "÷"],
        ["7", "8", "9", "×"],
        ["4", "5", "6", "−"],
        ["1", "2", "3", "+"],
        ["0", ".", "="],
    ]
    private var calculator = Calculator()

    private let display: UILabel = {
        let label = UILabel()
        label.font = .monospacedDigitSystemFont(ofSize: 72, weight: .light)
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.3
        label.textAlignment = .right
        label.accessibilityIdentifier = "display"
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Calculator"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [display] + rows.map(makeRow))
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        display.text = calculator.display
    }

    private func makeRow(_ keys: [String]) -> UIStackView {
        let row = UIStackView(arrangedSubviews: keys.map(makeKey))
        row.spacing = 12
        row.distribution = keys.count == 4 ? .fillEqually : .fill
        if keys.count == 3 {
            // The zero is as wide as two keys and the space between them.
            row.arrangedSubviews[1].widthAnchor.constraint(equalTo: row.arrangedSubviews[2].widthAnchor).isActive = true
            row.arrangedSubviews[0].widthAnchor
                .constraint(equalTo: row.arrangedSubviews[1].widthAnchor, multiplier: 2, constant: 12).isActive = true
        }
        return row
    }

    private func makeKey(_ key: String) -> UIButton {
        var configuration = UIButton.Configuration.filled()
        configuration.cornerStyle = .capsule
        configuration.attributedTitle = AttributedString(
            key, attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 28, weight: .medium)])
        )
        configuration.baseBackgroundColor = switch key {
        case "÷", "×", "−", "+", "=": .systemOrange
        case "AC", "+/-", "%": .systemGray
        default: .darkGray
        }
        let button = UIButton(configuration: configuration, primaryAction: UIAction { [unowned self] _ in
            calculator.press(key)
            display.text = calculator.display
        })
        button.heightAnchor.constraint(equalToConstant: 72).isActive = true
        return button
    }
}

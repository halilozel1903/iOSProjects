import UIKit

/// A keyboard with numbers. The system shows it in every app once it is turned on in Settings.
final class KeyboardViewController: UIInputViewController {

    private static let delete = "⌫"
    private static let nextKeyboard = "🌐"

    override func viewDidLoad() {
        super.viewDidLoad()
        let rows = [["1", "2", "3"], ["4", "5", "6"], ["7", "8", "9"], [Self.nextKeyboard, "0", Self.delete]]
        let stack = UIStackView(arrangedSubviews: rows.map { row in
            let rowStack = UIStackView(arrangedSubviews: row.map(makeKey))
            rowStack.spacing = 6
            rowStack.distribution = .fillEqually
            return rowStack
        })
        stack.axis = .vertical
        stack.spacing = 6
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        let height = view.heightAnchor.constraint(equalToConstant: 230)
        // The system sets a height of its own for a moment, and the two would conflict.
        height.priority = .defaultHigh
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.topAnchor, constant: 6),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -6),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 6),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -6),
            height,
        ])
    }

    private func makeKey(_ key: String) -> UIButton {
        var configuration = UIButton.Configuration.filled()
        configuration.baseBackgroundColor = .systemBackground
        configuration.baseForegroundColor = .label
        configuration.attributedTitle = AttributedString(
            key, attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 24)])
        )
        if key == Self.nextKeyboard {
            // A tap switches to the next keyboard, and a long press shows the list.
            let button = UIButton(configuration: configuration)
            button.accessibilityLabel = "Next keyboard"
            button.addTarget(self, action: #selector(handleInputModeList(from:with:)), for: .allTouchEvents)
            return button
        }
        let button = UIButton(configuration: configuration, primaryAction: UIAction { [unowned self] _ in
            if key == Self.delete {
                textDocumentProxy.deleteBackward()
            } else {
                textDocumentProxy.insertText(key)
            }
        })
        if key == Self.delete { button.accessibilityLabel = "Delete" }
        return button
    }
}

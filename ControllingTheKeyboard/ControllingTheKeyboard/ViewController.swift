import UIKit

/// Three ways to close the keyboard: the return key, a tap next to the field, and a button.
final class ViewController: UIViewController {

    private let messageField: UITextField = {
        let field = UITextField()
        field.placeholder = "Write something"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let hintLabel: UILabel = {
        let label = UILabel()
        label.text = "The bar with the button sits on top of the keyboard and follows it."
        label.font = .preferredFont(forTextStyle: .subheadline)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var closeButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Close keyboard") { [unowned self] _ in
            closeKeyboard()
        }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Keyboard"
        view.backgroundColor = .systemBackground
        messageField.delegate = self
        messageField.returnKeyType = .done
        let stack = UIStackView(arrangedSubviews: [messageField, hintLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        view.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(closeKeyboard)))

        // The keyboard layout guide has the place of the keyboard, or of the bottom edge when it is closed.
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(closeButton)
        NSLayoutConstraint.activate([
            closeButton.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            closeButton.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            closeButton.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor, constant: -12),
        ])
    }

    @objc private func closeKeyboard() {
        view.endEditing(true)
    }
}

extension ViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}

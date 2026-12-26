import UIKit

/// A form that scrolls out of the way of the keyboard. The return key goes to the next field.
final class ViewController: UIViewController {

    private let nameField: UITextField = {
        let field = UITextField()
        field.placeholder = "First name"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let surnameField: UITextField = {
        let field = UITextField()
        field.placeholder = "Last name"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let emailField: UITextField = {
        let field = UITextField()
        field.placeholder = "Email"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private lazy var sendButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Send") { [unowned self] _ in send() }
    )

    private lazy var fields = [nameField, surnameField, emailField]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Form"
        view.backgroundColor = .systemBackground
        for field in fields {
            field.delegate = self
            field.returnKeyType = field === emailField ? .send : .next
        }
        nameField.textContentType = .givenName
        surnameField.textContentType = .familyName
        emailField.textContentType = .emailAddress
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none

        let stack = UIStackView(arrangedSubviews: [nameField, surnameField, emailField, sendButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        let scrollView = UIScrollView()
        scrollView.keyboardDismissMode = .interactive
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(stack)
        NSLayoutConstraint.activate([
            // The scroll view ends where the keyboard starts, so every field can be reached.
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor),

            stack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 24),
            stack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }

    private func send() {
        if let empty = fields.first(where: { ($0.text ?? "").isEmpty }) {
            empty.becomeFirstResponder()
            return
        }
        view.endEditing(true)
        let alert = UIAlertController(
            title: "Thank you, \(nameField.text ?? "")", message: "This example doesn't send anything.", preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension ViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if let index = fields.firstIndex(of: textField), index + 1 < fields.count {
            fields[index + 1].becomeFirstResponder()
        } else {
            send()
        }
        return false
    }
}

import UIKit

/// Checks a sign-up form and reports problems with a `UIAlertController`.
final class ViewController: UIViewController {

    private let usernameField: UITextField = {
        let field = UITextField()
        field.placeholder = "Username"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let passwordField: UITextField = {
        let field = UITextField()
        field.placeholder = "Password"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let repeatField: UITextField = {
        let field = UITextField()
        field.placeholder = "Password again"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let choiceLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .subheadline)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var signUpButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Sign up") { [unowned self] _ in signUp() }
    )

    private lazy var choiceButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Alert with choices") { [unowned self] _ in
            askForChoice()
        }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Alerts"
        view.backgroundColor = .systemBackground
        usernameField.autocapitalizationType = .none
        passwordField.isSecureTextEntry = true
        repeatField.isSecureTextEntry = true
        choiceButton.configuration = .tinted()
        choiceButton.configuration?.title = "Alert with choices"
        let stack = UIStackView(arrangedSubviews: [usernameField, passwordField, repeatField, signUpButton, choiceButton, choiceLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }

    private func signUp() {
        let problem = SignUpForm(
            username: usernameField.text ?? "",
            password: passwordField.text ?? "",
            repeatedPassword: repeatField.text ?? ""
        ).problem
        showAlert(title: problem == nil ? "Welcome" : "Check the form", message: problem ?? "You are signed up.")
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    /// Every button of an alert has its own closure, so no delegate is needed.
    private func askForChoice() {
        let alert = UIAlertController(title: "Pick one", message: "The label below shows your answer.", preferredStyle: .alert)
        for title in ["First", "Second"] {
            alert.addAction(UIAlertAction(title: title, style: .default) { [weak self] _ in
                self?.choiceLabel.text = "You picked \(title)"
            })
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel) { [weak self] _ in
            self?.choiceLabel.text = "You cancelled"
        })
        present(alert, animated: true)
    }
}

struct SignUpForm {
    var username: String
    var password: String
    var repeatedPassword: String

    /// The first thing that is wrong, or nil when the form is complete.
    var problem: String? {
        if username.trimmingCharacters(in: .whitespaces).isEmpty { return "Enter a username." }
        if password.isEmpty { return "Enter a password." }
        if password != repeatedPassword { return "The passwords are not the same." }
        return nil
    }
}

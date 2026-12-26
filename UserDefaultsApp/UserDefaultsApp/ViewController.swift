import UIKit

/// Saves a number that is still there after the app is closed.
final class ViewController: UIViewController {

    private let key = "number"

    private let numberField: UITextField = {
        let field = UITextField()
        field.placeholder = "What's your number?"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let numberLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var saveButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Save") { [unowned self] _ in save() }
    )

    private lazy var deleteButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Delete") { [unowned self] _ in remove() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "User Defaults"
        view.backgroundColor = .systemBackground
        numberField.keyboardType = .numberPad
        let stack = UIStackView(arrangedSubviews: [numberField, saveButton, deleteButton, numberLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        update()
    }

    private func save() {
        view.endEditing(true)
        guard let number = Int(numberField.text ?? "") else {
            numberLabel.text = "Enter a number"
            return
        }
        UserDefaults.standard.set(number, forKey: key)
        numberField.text = nil
        update()
    }

    private func remove() {
        UserDefaults.standard.removeObject(forKey: key)
        update()
    }

    private func update() {
        // `integer(forKey:)` would say 0 when nothing is saved.
        let number = UserDefaults.standard.object(forKey: key) as? Int
        numberLabel.text = number.map { "Your number is \($0)" } ?? "No number saved"
        deleteButton.isEnabled = number != nil
    }
}

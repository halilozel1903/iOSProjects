import UIKit

/// Explains how to turn the keyboard on, and has a field to try it.
final class ViewController: UIViewController {

    private let stepsLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let tryField: UITextField = {
        let field = UITextField()
        field.placeholder = "Try the keyboard here"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private lazy var settingsButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Open Settings") { [unowned self] _ in openSettings() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Number Keyboard"
        view.backgroundColor = .systemBackground
        stepsLabel.textAlignment = .natural
        stepsLabel.text = """
            1. Open Settings, General, Keyboard, Keyboards.
            2. Tap Add New Keyboard and pick Number Keyboard.
            3. Come back, tap the field and switch with the globe key.
            """
        let stack = UIStackView(arrangedSubviews: [stepsLabel, settingsButton, tryField])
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

    private func openSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(url)
    }
}

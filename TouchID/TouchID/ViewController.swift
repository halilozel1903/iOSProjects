import LocalAuthentication
import UIKit

/// Says which kind of biometrics the phone has, and asks for it.
final class ViewController: UIViewController {

    private let kindLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "Not checked yet"
        label.font = .preferredFont(forTextStyle: .title3)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var checkButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Check") { [unowned self] _ in check() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Face ID and Touch ID"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [kindLabel, statusLabel, checkButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        // The context knows the kind only after it was asked if it can be used.
        let context = LAContext()
        _ = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil)
        kindLabel.text = switch context.biometryType {
        case .faceID: "This phone has Face ID"
        case .touchID: "This phone has Touch ID"
        case .opticID: "This device has Optic ID"
        default: "This device has no biometrics"
        }
    }

    private func check() {
        // A context remembers the answer, so every check needs a new one.
        let context = LAContext()
        checkButton.isEnabled = false
        Task {
            do {
                try await context.evaluatePolicy(
                    .deviceOwnerAuthenticationWithBiometrics, localizedReason: "This only shows how it works."
                )
                statusLabel.text = "It's you"
            } catch {
                statusLabel.text = error.localizedDescription
            }
            checkButton.isEnabled = true
        }
    }
}

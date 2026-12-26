import LocalAuthentication
import UIKit

/// Hides pictures until the owner of the phone unlocks them. The passcode works when biometrics don't.
final class ViewController: UIViewController {

    private let messageLabel: UILabel = {
        let label = UILabel()
        label.text = "The pictures are locked"
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var unlockButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Show the pictures") { [unowned self] _ in unlock() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Locked Gallery"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [messageLabel, unlockButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }

    private func unlock() {
        Task {
            do {
                try await LAContext().evaluatePolicy(.deviceOwnerAuthentication, localizedReason: "Opens the gallery.")
                messageLabel.text = "The pictures are locked"
                show(GalleryViewController(), sender: self)
            } catch LAError.passcodeNotSet {
                messageLabel.text = "Set a passcode in Settings first"
            } catch {
                messageLabel.text = error.localizedDescription
            }
        }
    }
}

import MBProgressHUD
import UIKit

/// Shows a view from a Swift package. MBProgressHUD covers the screen while something is loading.
final class ViewController: UIViewController {

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "Ready"
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var loadButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Load") { [unowned self] _ in load() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Swift Package"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [statusLabel, loadButton])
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

    private func load() {
        let hud = MBProgressHUD.showAdded(to: view, animated: true)
        hud.label.text = "Loading"
        hud.detailsLabel.text = "This takes two seconds"
        statusLabel.text = "Loading …"
        Task {
            try? await Task.sleep(for: .seconds(2))
            hud.hide(animated: true)
            statusLabel.text = "Loaded"
        }
    }
}

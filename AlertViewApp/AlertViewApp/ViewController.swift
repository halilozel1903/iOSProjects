import UIKit

/// Shows the two styles of `UIAlertController` and the three styles of its buttons.
final class ViewController: UIViewController {

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.text = "Nothing picked yet"
        label.font = .preferredFont(forTextStyle: .title3)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var alertButton: UIButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Show alert") { [unowned self] _ in
            show(.alert, from: alertButton)
        }
    )

    private lazy var sheetButton: UIButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Show action sheet") { [unowned self] _ in
            show(.actionSheet, from: sheetButton)
        }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Alert styles"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [resultLabel, alertButton, sheetButton])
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

    private func show(_ style: UIAlertController.Style, from button: UIButton) {
        let alert = UIAlertController(title: "Delete the photo?", message: "This is only an example.", preferredStyle: style)
        let actions: [(String, UIAlertAction.Style)] = [("Keep", .default), ("Delete", .destructive), ("Cancel", .cancel)]
        for (title, style) in actions {
            alert.addAction(UIAlertAction(title: title, style: style) { [weak self] _ in
                self?.resultLabel.text = "You picked \(title)"
            })
        }
        // An action sheet needs to know where it comes from.
        alert.popoverPresentationController?.sourceView = button
        alert.popoverPresentationController?.sourceRect = button.bounds
        present(alert, animated: true)
    }
}

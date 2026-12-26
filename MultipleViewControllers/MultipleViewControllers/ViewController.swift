import UIKit

/// Shows a second screen with a transition, and closes it again.
final class ViewController: UIViewController {

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "First screen"
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var goButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Go") { [unowned self] _ in showSecondScreen() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "First"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [titleLabel, goButton])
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

    private func showSecondScreen() {
        let second = SecondViewController()
        second.modalPresentationStyle = .fullScreen
        second.modalTransitionStyle = .flipHorizontal
        present(second, animated: true)
    }
}

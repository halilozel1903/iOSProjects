import UIKit

final class SecondViewController: UIViewController {

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Second screen"
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var returnButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Return") { [unowned self] _ in
            dismiss(animated: true)
        }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Second"
        view.backgroundColor = .systemBackground
        view.backgroundColor = .systemMint
        let stack = UIStackView(arrangedSubviews: [titleLabel, returnButton])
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
}

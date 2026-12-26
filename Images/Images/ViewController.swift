import UIKit

/// Switches between two images from the app bundle.
final class ViewController: UIViewController {

    private let flags = [(name: "Türkiye", image: "tr.png"), (name: "Azerbaijan", image: "az.gif")]
    private var index = 0

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title1)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var changeButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Change") { [unowned self] _ in change() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Images"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [imageView, nameLabel, changeButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        imageView.heightAnchor.constraint(equalToConstant: 220).isActive = true
        showFlag()
    }

    private func change() {
        index = (index + 1) % flags.count
        showFlag()
    }

    private func showFlag() {
        imageView.image = UIImage(named: flags[index].image)
        nameLabel.text = flags[index].name
    }
}

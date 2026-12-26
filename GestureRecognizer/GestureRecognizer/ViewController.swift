import UIKit

/// Changes a picture when it is tapped.
final class ViewController: UIViewController {

    private let fruits = [(name: "Strawberry", image: "strawberry.jpg"), (name: "Green plum", image: "plum.jpg")]
    private var index = 0

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 16
        // An image view ignores touches until this is on.
        imageView.isUserInteractionEnabled = true
        imageView.isAccessibilityElement = true
        imageView.accessibilityTraits = .button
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

    private let hintLabel: UILabel = {
        let label = UILabel()
        label.text = "Tap the picture"
        label.font = .preferredFont(forTextStyle: .subheadline)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Tap Gesture"
        view.backgroundColor = .systemBackground
        imageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(showNextFruit)))
        let stack = UIStackView(arrangedSubviews: [imageView, nameLabel, hintLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        imageView.heightAnchor.constraint(equalToConstant: 280).isActive = true
        showFruit()
    }

    @objc private func showNextFruit() {
        index = (index + 1) % fruits.count
        UIView.transition(with: imageView, duration: 0.4, options: .transitionFlipFromRight) { self.showFruit() }
    }

    private func showFruit() {
        imageView.image = UIImage(named: fruits[index].image)
        imageView.accessibilityLabel = fruits[index].name
        nameLabel.text = fruits[index].name
    }
}

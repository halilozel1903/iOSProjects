import UIKit

/// Shows another color and arrow for each of the four swipe directions.
final class ViewController: UIViewController {

    private let directions: [(direction: UISwipeGestureRecognizer.Direction, name: String, color: UIColor)] = [
        (.up, "up", .systemGreen), (.down, "down", .systemOrange),
        (.left, "left", .systemPink), (.right, "right", .systemBlue),
    ]
    private let card = UIView()
    private let arrowView = UIImageView(image: UIImage(systemName: "hand.draw"))

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Swipe over the card"
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Swipe Gestures"
        view.backgroundColor = .systemBackground
        card.backgroundColor = .systemGray
        card.layer.cornerRadius = 24
        arrowView.tintColor = .white
        arrowView.contentMode = .scaleAspectFit
        arrowView.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(arrowView)
        // One recognizer reports one direction when it should know which.
        for item in directions {
            let recognizer = UISwipeGestureRecognizer(target: self, action: #selector(swiped))
            recognizer.direction = item.direction
            card.addGestureRecognizer(recognizer)
        }
        card.accessibilityIdentifier = "card"
        let stack = UIStackView(arrangedSubviews: [card, nameLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        NSLayoutConstraint.activate([
            card.heightAnchor.constraint(equalToConstant: 320),
            arrowView.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            arrowView.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            arrowView.widthAnchor.constraint(equalToConstant: 120),
            arrowView.heightAnchor.constraint(equalToConstant: 120),
        ])
    }

    @objc private func swiped(_ recognizer: UISwipeGestureRecognizer) {
        guard let item = directions.first(where: { $0.direction == recognizer.direction }) else { return }
        card.backgroundColor = item.color
        arrowView.image = UIImage(systemName: "arrow.\(item.name)")
        nameLabel.text = "Swiped \(item.name)"
    }
}

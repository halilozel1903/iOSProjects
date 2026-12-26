import UIKit

/// Reacts to swipes and to shaking the phone.
final class ViewController: UIViewController {

    private let symbolLabel: UILabel = {
        let label = UILabel()
        label.text = "👋"
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let textLabel: UILabel = {
        let label = UILabel()
        label.text = "Swipe left or right, or shake the phone"
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Swipe and Shake"
        view.backgroundColor = .systemBackground
        symbolLabel.font = .systemFont(ofSize: 96)
        let stack = UIStackView(arrangedSubviews: [symbolLabel, textLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        for direction in [UISwipeGestureRecognizer.Direction.left, .right] {
            let recognizer = UISwipeGestureRecognizer(target: self, action: #selector(swiped))
            recognizer.direction = direction
            view.addGestureRecognizer(recognizer)
        }
    }

    @objc private func swiped(_ recognizer: UISwipeGestureRecognizer) {
        symbolLabel.text = recognizer.direction == .left ? "👈" : "👉"
        textLabel.text = recognizer.direction == .left ? "Swiped left" : "Swiped right"
    }

    // The simulator shakes with Device, Shake.
    override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        guard motion == .motionShake else { return super.motionEnded(motion, with: event) }
        symbolLabel.text = "🫨"
        textLabel.text = "Shaken"
    }
}

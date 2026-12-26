import UIKit

/// Plays an animation from single images, and moves a view with `UIView.animate`.
final class ViewController: UIViewController {

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.animationImages = BouncingBall.frames(count: 30)
        imageView.animationDuration = 1
        imageView.image = imageView.animationImages?.first
        return imageView
    }()

    // The title changes, so it is only in the configuration. VoiceOver would keep reading the title of the action.
    private lazy var playButton = UIButton(
        configuration: .filled(), primaryAction: UIAction { [unowned self] _ in
            togglePlaying()
        }
    )

    private lazy var fadeButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Fade in") { [unowned self] _ in fadeIn() }
    )

    private lazy var slideButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Slide in") { [unowned self] _ in slideIn() }
    )

    private lazy var growButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Grow") { [unowned self] _ in grow() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        playButton.configuration?.title = "Start animation"
        title = "Animations"
        view.backgroundColor = .systemBackground
        let effects = UIStackView(arrangedSubviews: [fadeButton, slideButton, growButton])
        effects.spacing = 8
        effects.distribution = .fillEqually
        let stack = UIStackView(arrangedSubviews: [imageView, playButton, effects])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        imageView.heightAnchor.constraint(equalToConstant: 300).isActive = true
    }

    private func togglePlaying() {
        if imageView.isAnimating {
            imageView.stopAnimating()
        } else {
            imageView.startAnimating()
        }
        playButton.configuration?.title = imageView.isAnimating ? "Stop animation" : "Start animation"
    }

    private func fadeIn() {
        imageView.alpha = 0
        UIView.animate(withDuration: 1) { self.imageView.alpha = 1 }
    }

    // A transform moves and scales a view without touching its Auto Layout constraints.
    private func slideIn() {
        imageView.transform = CGAffineTransform(translationX: -view.bounds.width, y: 0)
        UIView.animate(withDuration: 1, delay: 0, options: .curveEaseOut) { self.imageView.transform = .identity }
    }

    private func grow() {
        imageView.transform = CGAffineTransform(scaleX: 0.01, y: 0.01)
        UIView.animate(withDuration: 1, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0) {
            self.imageView.transform = .identity
        }
    }
}

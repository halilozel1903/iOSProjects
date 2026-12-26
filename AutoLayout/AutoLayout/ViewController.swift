import UIKit

/// Lays out an image and a text with layout anchors.
final class ViewController: UIViewController {

    private let bearImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "bear_first"))
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.text = "Join us today in our fun and games!"
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Auto Layout"
        view.backgroundColor = .systemBackground

        // The guide takes the upper half of the screen, and the image sits in the middle of it.
        let topHalf = UILayoutGuide()
        view.addLayoutGuide(topHalf)
        view.addSubview(bearImageView)
        view.addSubview(descriptionLabel)

        NSLayoutConstraint.activate([
            topHalf.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            topHalf.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            topHalf.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            topHalf.heightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.heightAnchor, multiplier: 0.5),

            bearImageView.centerXAnchor.constraint(equalTo: topHalf.centerXAnchor),
            bearImageView.centerYAnchor.constraint(equalTo: topHalf.centerYAnchor),
            bearImageView.heightAnchor.constraint(equalTo: topHalf.heightAnchor, multiplier: 0.7),
            bearImageView.widthAnchor.constraint(equalTo: bearImageView.heightAnchor),

            descriptionLabel.topAnchor.constraint(equalTo: topHalf.bottomAnchor, constant: 24),
            descriptionLabel.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }
}

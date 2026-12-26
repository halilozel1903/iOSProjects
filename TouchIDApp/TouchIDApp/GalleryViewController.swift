import UIKit

final class GalleryViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Pictures"
        view.backgroundColor = .systemBackground
        let symbols: [(String, UIColor)] = [
            ("camera.macro", .systemPink), ("mountain.2.fill", .systemTeal), ("sun.max.fill", .systemOrange),
        ]
        let pictures = symbols.map { symbol, color in
            let imageView = UIImageView(image: UIImage(systemName: symbol))
            imageView.tintColor = color
            imageView.contentMode = .scaleAspectFit
            imageView.heightAnchor.constraint(equalToConstant: 120).isActive = true
            return imageView
        }
        let stack = UIStackView(arrangedSubviews: pictures)
        stack.axis = .vertical
        stack.spacing = 40
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        // Lock again when the app goes to the background.
        NotificationCenter.default.addObserver(
            self, selector: #selector(lock), name: UIScene.didEnterBackgroundNotification, object: nil
        )
    }

    @objc private func lock() {
        navigationController?.popViewController(animated: false)
    }
}

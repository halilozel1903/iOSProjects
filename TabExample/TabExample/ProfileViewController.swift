import UIKit

final class ProfileViewController: UIViewController {

    private let photoView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "halil.jpg"))
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 80
        return imageView
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Halil Özel"
        label.font = .preferredFont(forTextStyle: .title1)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Profile"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [photoView, nameLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        photoView.widthAnchor.constraint(equalToConstant: 160).isActive = true
        photoView.heightAnchor.constraint(equalToConstant: 160).isActive = true
    }
}

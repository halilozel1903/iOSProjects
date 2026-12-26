import UIKit

/// Downloads an image and keeps it, so the next start works without a connection.
final class ViewController: UIViewController {

    private let url = URL(string: "https://picsum.photos/id/1015/1200/800")!
    private let file = URL.cachesDirectory.appending(path: "photo.jpg")

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .headline)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var deleteButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Delete and load again") { [unowned self] _ in
            deleteAndLoad()
        }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Image from the web"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [imageView, statusLabel, deleteButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        imageView.heightAnchor.constraint(equalToConstant: 260).isActive = true
        load()
    }

    private func load() {
        if let image = UIImage(contentsOfFile: file.path()) {
            show(image, text: "From the disk")
            return
        }
        statusLabel.text = "Loading …"
        deleteButton.isEnabled = false
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                guard let image = UIImage(data: data) else { throw URLError(.cannotDecodeContentData) }
                try data.write(to: file)
                show(image, text: "From the web, \(data.count.formatted(.byteCount(style: .file)))")
            } catch {
                statusLabel.text = error.localizedDescription
            }
            deleteButton.isEnabled = true
        }
    }

    private func show(_ image: UIImage, text: String) {
        imageView.image = image
        statusLabel.text = text
    }

    private func deleteAndLoad() {
        try? FileManager.default.removeItem(at: file)
        imageView.image = nil
        load()
    }
}

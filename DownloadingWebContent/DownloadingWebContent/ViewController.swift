import UIKit

/// Downloads the HTML of a page with async/await and shows it as text.
final class ViewController: UIViewController {

    private let url = URL(string: "https://www.swift.org")!

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .headline)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let textView: UITextView = {
        let textView = UITextView()
        textView.isEditable = false
        textView.font = .monospacedSystemFont(ofSize: 12, weight: .regular)
        textView.backgroundColor = .secondarySystemBackground
        textView.layer.cornerRadius = 12
        textView.textContainerInset = UIEdgeInsets(top: 12, left: 8, bottom: 12, right: 8)
        return textView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Download"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [statusLabel, textView])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        Task { await download() }
    }

    private func download() async {
        statusLabel.text = "Downloading …"
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let status = (response as? HTTPURLResponse)?.statusCode, status == 200 else {
                throw URLError(.badServerResponse)
            }
            statusLabel.text = "\(url.host() ?? ""): \(data.count.formatted(.byteCount(style: .file)))"
            textView.text = String(decoding: data, as: UTF8.self)
        } catch {
            statusLabel.text = error.localizedDescription
        }
    }
}

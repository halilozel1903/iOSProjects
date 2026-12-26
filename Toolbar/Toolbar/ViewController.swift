import UIKit

/// A toolbar with a button that starts a download and one that stops it.
final class ViewController: UIViewController {

    private let progressView = UIProgressView()

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "Nothing is loading"
        label.font = .preferredFont(forTextStyle: .title3)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private var loading: Task<Void, Never>?

    private lazy var startItem = UIBarButtonItem(
        title: "Load", primaryAction: UIAction { [unowned self] _ in start() }
    )

    private lazy var stopItem = UIBarButtonItem(
        title: "Stop", primaryAction: UIAction { [unowned self] _ in loading?.cancel() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Toolbar"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [statusLabel, progressView])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        toolbarItems = [startItem, .flexibleSpace(), stopItem]
        navigationController?.isToolbarHidden = false
        stopItem.isEnabled = false
    }

    /// Counts to 100 in five seconds, in place of a real download.
    private func start() {
        startItem.isEnabled = false
        stopItem.isEnabled = true
        loading = Task {
            var percent = 0
            while percent < 100, !Task.isCancelled {
                percent += 1
                progressView.progress = Float(percent) / 100
                statusLabel.text = "Loading \(percent) %"
                try? await Task.sleep(for: .milliseconds(50))
            }
            statusLabel.text = percent == 100 ? "Loaded" : "Stopped at \(percent) %"
            startItem.isEnabled = true
            stopItem.isEnabled = false
        }
    }
}

import UIKit

/// Writes down every lifecycle call. Open the second screen and come back to see more of them.
final class ViewController: UIViewController {

    private var calls: [String] = []

    private let logLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var nextButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Next screen") { [unowned self] _ in showNext() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Lifecycle"
        view.backgroundColor = .systemBackground
        logLabel.textAlignment = .natural
        logLabel.font = .monospacedSystemFont(ofSize: 15, weight: .regular)
        let stack = UIStackView(arrangedSubviews: [nextButton, logLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        log()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        log()
    }

    override func viewIsAppearing(_ animated: Bool) {
        super.viewIsAppearing(animated)
        log()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        log()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        log()
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        log()
    }

    /// `#function` is the name of the function that calls this one.
    private func log(_ function: String = #function) {
        calls.append("\(calls.count + 1). \(function)")
        logLabel.text = calls.suffix(18).joined(separator: "\n")
    }

    private func showNext() {
        let next = UIViewController()
        next.view.backgroundColor = .systemMint
        next.title = "Go back"
        show(next, sender: self)
    }
}

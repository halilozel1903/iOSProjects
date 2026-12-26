import UIKit

/// Hears about the choice on another screen from the notification center.
final class ViewController: UIViewController {

    private let teamLabel: UILabel = {
        let label = UILabel()
        label.text = "Which team do you support?"
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var chooseButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Choose a team") { [unowned self] _ in chooseTeam() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Notification Center"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [teamLabel, chooseButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        // An observer with a selector is removed by itself when the controller goes away.
        Foundation.NotificationCenter.default.addObserver(
            self, selector: #selector(teamChosen), name: .teamChosen, object: nil
        )
    }

    private func chooseTeam() {
        present(UINavigationController(rootViewController: TeamPickerViewController()), animated: true)
    }

    @objc private func teamChosen(_ notification: Notification) {
        teamLabel.text = notification.userInfo?["team"] as? String
    }
}

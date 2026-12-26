import UIKit

/// Opens a second screen and hears from it through a delegate.
final class ViewController: UIViewController, TeamPickerDelegate {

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
        title = "Delegate"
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
    }

    private func chooseTeam() {
        let picker = TeamPickerViewController()
        picker.delegate = self
        present(UINavigationController(rootViewController: picker), animated: true)
    }

    func teamPicker(_ picker: TeamPickerViewController, didChoose team: String) {
        teamLabel.text = team
        dismiss(animated: true)
    }
}

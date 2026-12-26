import UIKit

extension Notification.Name {
    static let teamChosen = Notification.Name("teamChosen")
}

/// Posts the choice. It doesn't know who listens.
final class TeamPickerViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Teams"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: ["Beşiktaş", "Fenerbahçe", "Galatasaray"].map { team in
            UIButton(configuration: .filled(), primaryAction: UIAction(title: team) { [unowned self] _ in
                Foundation.NotificationCenter.default.post(name: .teamChosen, object: self, userInfo: ["team": team])
                dismiss(animated: true)
            })
        })
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }
}

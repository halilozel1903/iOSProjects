import UIKit

@MainActor
protocol TeamPickerDelegate: AnyObject {
    func teamPicker(_ picker: TeamPickerViewController, didChoose team: String)
}

final class TeamPickerViewController: UIViewController {

    /// Weak, because the delegate is the screen that shows this one.
    weak var delegate: TeamPickerDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Teams"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: ["Beşiktaş", "Fenerbahçe", "Galatasaray", "Trabzonspor"].map { team in
            UIButton(configuration: .filled(), primaryAction: UIAction(title: team) { [unowned self] _ in
                delegate?.teamPicker(self, didChoose: team)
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

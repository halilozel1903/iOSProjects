import UIKit

final class TeamViewController: UIViewController {
    private let team: Team

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let yearLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title3)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    init(team: Team) {
        self.team = team
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Club"
        view.backgroundColor = .systemBackground
        view.backgroundColor = .secondarySystemBackground
        nameLabel.text = team.name
        yearLabel.text = "Founded in \(team.year)"
        let shieldView = UIImageView(image: team.shield)
        shieldView.contentMode = .scaleAspectFit
        let stack = UIStackView(arrangedSubviews: [shieldView, nameLabel, yearLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        shieldView.heightAnchor.constraint(equalToConstant: 200).isActive = true
    }
}

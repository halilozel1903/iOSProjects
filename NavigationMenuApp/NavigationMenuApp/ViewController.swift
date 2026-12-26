import UIKit

/// A menu that slides in from the left, over the content.
final class ViewController: UIViewController {

    private static let menuWidth = 260.0
    private let pages = [("Home", "house"), ("Messages", "message"), ("Settings", "gear")]
    private let menu = UIStackView()
    private let shade = UIView()

    private lazy var menuLeading = menu.leadingAnchor.constraint(
        equalTo: view.leadingAnchor, constant: -Self.menuWidth
    )

    private var isOpen = false

    private let pageLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Menu"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [pageLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        pageLabel.text = pages[0].0

        shade.backgroundColor = .black
        shade.alpha = 0
        shade.frame = view.bounds
        shade.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        shade.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(toggle)))
        view.addSubview(shade)

        for (name, icon) in pages {
            var configuration = UIButton.Configuration.plain()
            configuration.title = name
            configuration.image = UIImage(systemName: icon)
            configuration.imagePadding = 12
            configuration.buttonSize = .large
            let button = UIButton(configuration: configuration, primaryAction: UIAction { [unowned self] _ in
                pageLabel.text = name
                toggle()
            })
            button.contentHorizontalAlignment = .leading
            menu.addArrangedSubview(button)
        }
        menu.addArrangedSubview(UIView())
        menu.axis = .vertical
        menu.backgroundColor = .secondarySystemBackground
        menu.isLayoutMarginsRelativeArrangement = true
        menu.layoutMargins = UIEdgeInsets(top: 16, left: 8, bottom: 16, right: 8)
        menu.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(menu)
        NSLayoutConstraint.activate([
            menuLeading,
            menu.widthAnchor.constraint(equalToConstant: Self.menuWidth),
            menu.topAnchor.constraint(equalTo: view.topAnchor),
            menu.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "Menu", image: UIImage(systemName: "line.3.horizontal"), target: self, action: #selector(toggle)
        )
    }

    @objc private func toggle() {
        isOpen.toggle()
        menuLeading.constant = isOpen ? 0 : -Self.menuWidth
        UIView.animate(withDuration: 0.3) {
            self.shade.alpha = self.isOpen ? 0.4 : 0
            self.view.layoutIfNeeded()
        }
    }
}

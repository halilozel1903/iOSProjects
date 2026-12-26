import UIKit

/// Buttons that change the background color.
final class ViewController: UIViewController {

    private let colors: [(name: String, color: UIColor)] = [
        ("Green", .systemGreen), ("Yellow", .systemYellow), ("Red", .systemRed),
        ("Blue", .systemBlue), ("Orange", .systemOrange), ("Gray", .systemGray),
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Colors"
        view.backgroundColor = .systemBackground
        let buttons = colors.map { name, color in
            var configuration = UIButton.Configuration.filled()
            configuration.baseBackgroundColor = .secondarySystemBackground
            configuration.baseForegroundColor = .label
            configuration.image = UIImage(systemName: "circle.fill")?.withTintColor(color, renderingMode: .alwaysOriginal)
            configuration.imagePadding = 8
            configuration.title = name
            configuration.buttonSize = .large
            return UIButton(configuration: configuration, primaryAction: UIAction { [unowned self] _ in
                UIView.animate(withDuration: 0.3) { self.view.backgroundColor = color }
            })
        }
        let stack = UIStackView(arrangedSubviews: buttons)
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }
}

import UIKit

/// Opens two screens as sheets. The second one takes only half of the screen.
final class ViewController: UIViewController {

    private lazy var secondButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Second screen") { [unowned self] _ in
            show("Second screen", color: .systemTeal, detents: [.large()])
        }
    )

    private lazy var thirdButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Third screen") { [unowned self] _ in
            show("Third screen", color: .systemOrange, detents: [.medium(), .large()])
        }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "First screen"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [secondButton, thirdButton])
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

    private func show(_ name: String, color: UIColor, detents: [UISheetPresentationController.Detent]) {
        let controller = SheetViewController(name: name, color: color)
        controller.sheetPresentationController?.detents = detents
        controller.sheetPresentationController?.prefersGrabberVisible = true
        present(controller, animated: true)
    }
}

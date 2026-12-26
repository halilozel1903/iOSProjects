import UIKit

/// Centers a square with constraints, and changes its size by changing one of them.
final class ViewController: UIViewController {

    private let square = UIView()
    private lazy var sizeConstraint = square.widthAnchor.constraint(equalToConstant: 200)

    private lazy var sizeButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Change size") { [unowned self] _ in changeSize() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Constraints in code"
        view.backgroundColor = .systemBackground
        square.backgroundColor = .systemRed
        square.translatesAutoresizingMaskIntoConstraints = false
        sizeButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(square)
        view.addSubview(sizeButton)

        NSLayoutConstraint.activate([
            square.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            square.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            square.heightAnchor.constraint(equalTo: square.widthAnchor),
            sizeConstraint,

            sizeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            sizeButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24),
        ])
    }

    private func changeSize() {
        sizeConstraint.constant = sizeConstraint.constant == 200 ? 100 : 200
        UIView.animate(withDuration: 0.4) { self.view.layoutIfNeeded() }
    }
}

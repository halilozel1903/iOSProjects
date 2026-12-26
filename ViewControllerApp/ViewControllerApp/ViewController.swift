import UIKit

/// Pushes one screen after another, and goes back to the first with one tap.
final class ViewController: UIViewController {

    private let number: Int

    private lazy var nextButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Next screen") { [unowned self] _ in
            show(ViewController(number: number + 1), sender: self)
        }
    )

    private lazy var firstButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Back to the first") { [unowned self] _ in
            navigationController?.popToRootViewController(animated: true)
        }
    )

    private let numberLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    init(number: Int = 1) {
        self.number = number
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Screen"
        view.backgroundColor = .systemBackground
        title = "Screen \(number)"
        numberLabel.text = "\(number)"
        numberLabel.font = .systemFont(ofSize: 96, weight: .bold)
        nextButton.isHidden = number == 3
        firstButton.isHidden = number == 1
        let stack = UIStackView(arrangedSubviews: [numberLabel, nextButton, firstButton])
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
}

import UIKit

/// Says if a number is a prime number, and by what it can be divided when it isn't.
final class ViewController: UIViewController {

    private let numberField: UITextField = {
        let field = UITextField()
        field.placeholder = "Enter a number"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var findButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Is it a prime number?") { [unowned self] _ in
            check()
        }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Prime Numbers"
        view.backgroundColor = .systemBackground
        numberField.keyboardType = .numberPad
        let stack = UIStackView(arrangedSubviews: [numberField, findButton, resultLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }

    private func check() {
        view.endEditing(true)
        guard let number = Int(numberField.text ?? ""), number > 0 else {
            resultLabel.text = "Enter a whole number above zero"
            return
        }
        if number == 1 {
            resultLabel.text = "1 is not a prime number"
        } else if let divisor = smallestDivisor(of: number) {
            resultLabel.text = "\(number) is not a prime number. It is \(divisor) × \(number / divisor)."
        } else {
            resultLabel.text = "\(number) is a prime number"
        }
    }

    /// The smallest divisor above 1, or nil for a prime number. No need to look past the square root.
    private func smallestDivisor(of number: Int) -> Int? {
        var divisor = 2
        while divisor <= number / divisor {
            if number.isMultiple(of: divisor) { return divisor }
            divisor += 1
        }
        return nil
    }
}

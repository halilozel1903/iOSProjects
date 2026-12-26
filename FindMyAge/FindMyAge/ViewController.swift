import UIKit

/// Works out an age from the year of birth.
final class ViewController: UIViewController {

    private let yearField: UITextField = {
        let field = UITextField()
        field.placeholder = "Year of birth"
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
        configuration: .filled(), primaryAction: UIAction(title: "Find my age") { [unowned self] _ in findAge() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Find My Age"
        view.backgroundColor = .systemBackground
        yearField.keyboardType = .numberPad
        let stack = UIStackView(arrangedSubviews: [yearField, findButton, resultLabel])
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

    private func findAge() {
        view.endEditing(true)
        let thisYear = Calendar(identifier: .gregorian).component(.year, from: .now)
        guard let year = Int(yearField.text ?? ""), (thisYear - 130...thisYear).contains(year) else {
            resultLabel.text = "Enter a year between \(thisYear - 130) and \(thisYear)"
            return
        }
        // The year alone doesn't say if this year's birthday is over.
        let age = thisYear - year
        resultLabel.text = age == 0 ? "You were born this year" : "You are \(age - 1) or \(age) years old"
    }
}

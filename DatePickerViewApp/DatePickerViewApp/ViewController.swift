import UIKit

/// A date picker in place of the keyboard, for a date of birth.
final class ViewController: UIViewController {

    private let dateField: UITextField = {
        let field = UITextField()
        field.placeholder = "Date of birth"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let ageLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title3)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .wheels
        picker.maximumDate = .now
        return picker
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Date Picker"
        view.backgroundColor = .systemBackground
        datePicker.addTarget(self, action: #selector(dateChanged), for: .valueChanged)
        dateField.inputView = datePicker
        // The caret and the text menu make no sense for a date.
        dateField.tintColor = .clear
        let toolbar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 320, height: 44))
        toolbar.items = [
            .flexibleSpace(),
            UIBarButtonItem(systemItem: .done, primaryAction: UIAction { [unowned self] _ in
                dateChanged()
                view.endEditing(true)
            }),
        ]
        dateField.inputAccessoryView = toolbar
        let stack = UIStackView(arrangedSubviews: [dateField, ageLabel])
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

    @objc private func dateChanged() {
        dateField.text = datePicker.date.formatted(date: .long, time: .omitted)
        let age = Calendar.current.dateComponents([.year], from: datePicker.date, to: .now).year ?? 0
        ageLabel.text = "\(age) years old"
    }
}

import UIKit

/// A picker with two columns. The second one depends on the first.
final class ViewController: UIViewController {

    private let countries = [
        (name: "Türkiye", cities: ["Ankara", "Istanbul", "Izmir", "Trabzon"]),
        (name: "Germany", cities: ["Berlin", "Hamburg", "Munich"]),
        (name: "Japan", cities: ["Kyoto", "Osaka", "Tokyo"]),
    ]
    private let picker = UIPickerView()

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Picker View"
        view.backgroundColor = .systemBackground
        picker.dataSource = self
        picker.delegate = self
        let stack = UIStackView(arrangedSubviews: [resultLabel, picker])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        update()
    }

    private func update() {
        let country = countries[picker.selectedRow(inComponent: 0)]
        resultLabel.text = "\(country.cities[picker.selectedRow(inComponent: 1)]), \(country.name)"
    }
}

extension ViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        2
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        component == 0 ? countries.count : countries[pickerView.selectedRow(inComponent: 0)].cities.count
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if component == 0 { return countries[row].name }
        let cities = countries[pickerView.selectedRow(inComponent: 0)].cities
        return cities.indices.contains(row) ? cities[row] : nil
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if component == 0 {
            pickerView.reloadComponent(1)
            pickerView.selectRow(0, inComponent: 1, animated: true)
        }
        update()
    }
}

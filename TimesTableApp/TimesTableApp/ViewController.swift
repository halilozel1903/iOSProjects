import UIKit

/// Shows the times table of the number on the slider.
final class ViewController: UIViewController {

    private let tableView = UITableView()

    private let slider: UISlider = {
        let slider = UISlider()
        slider.minimumValue = 1
        slider.maximumValue = 20
        slider.value = 7
        slider.accessibilityLabel = "Number"
        return slider
    }()

    private var number: Int { Int(slider.value.rounded()) }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Times Table"
        view.backgroundColor = .systemBackground
        slider.addAction(UIAction { [unowned self] _ in update() }, for: .valueChanged)
        tableView.dataSource = self
        tableView.allowsSelection = false
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Line")
        let stack = UIStackView(arrangedSubviews: [slider, tableView])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        update()
    }

    private func update() {
        title = "Times table of \(number)"
        tableView.reloadData()
    }
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        20
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Line", for: indexPath)
        var content = cell.defaultContentConfiguration()
        let factor = indexPath.row + 1
        content.text = "\(factor) × \(number) = \(factor * number)"
        cell.contentConfiguration = content
        return cell
    }
}

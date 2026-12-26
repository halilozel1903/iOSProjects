import UIKit

/// A to-do list. Tap an item to check it off, swipe to delete it.
final class ViewController: UITableViewController {

    private let store = ToDoStore()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "To Do List"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Item")
        navigationItem.leftBarButtonItem = editButtonItem
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: UIAction { [unowned self] _ in
            askForItem()
        })
    }

    private func askForItem() {
        let alert = UIAlertController(title: "New item", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.placeholder = "Buy milk" }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Add", style: .default) { [weak self, weak alert] _ in
            guard let self, store.add(alert?.textFields?.first?.text ?? "") else { return }
            tableView.insertRows(at: [IndexPath(row: store.items.count - 1, section: 0)], with: .automatic)
        })
        present(alert, animated: true)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        store.items.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Item", for: indexPath)
        let item = store.items[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = item.title
        content.textProperties.color = item.isDone ? .secondaryLabel : .label
        content.image = UIImage(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
        cell.contentConfiguration = content
        cell.accessibilityValue = item.isDone ? "Done" : "Not done"
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        store.toggle(at: indexPath.row)
        tableView.reloadRows(at: [indexPath], with: .automatic)
    }

    override func tableView(
        _ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath
    ) {
        guard editingStyle == .delete else { return }
        store.remove(at: indexPath.row)
        tableView.deleteRows(at: [indexPath], with: .automatic)
    }

    override func tableView(_ tableView: UITableView, moveRowAt source: IndexPath, to destination: IndexPath) {
        store.move(from: source.row, to: destination.row)
    }
}

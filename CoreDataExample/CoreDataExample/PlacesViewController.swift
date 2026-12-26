import UIKit

/// The list of saved cities.
final class PlacesViewController: UITableViewController {
    private let store: PlaceStore
    private var cities: [City] = []

    init(store: PlaceStore) {
        self.store = store
        super.init(style: .plain)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Cities"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "City")
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: UIAction { [unowned self] _ in
            show(NewPlaceViewController(store: store), sender: self)
        })
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        do {
            cities = try store.all()
        } catch {
            showError(error)
        }
        tableView.reloadData()
        updateEmptyState()
    }

    private func updateEmptyState() {
        guard cities.isEmpty else {
            tableView.backgroundView = nil
            return
        }
        var empty = UIContentUnavailableConfiguration.empty()
        empty.image = UIImage(systemName: "building.2")
        empty.text = "No cities yet"
        empty.secondaryText = "Tap + to add the first one."
        // Not contentUnavailableConfiguration: VoiceOver reads only what belongs to the table.
        tableView.backgroundView = UIContentUnavailableView(configuration: empty)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        cities.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "City", for: indexPath)
        let city = cities[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = city.name
        content.secondaryText = city.country
        content.image = city.image.flatMap(UIImage.init(data:)) ?? UIImage(systemName: "photo")
        content.imageProperties.maximumSize = CGSize(width: 60, height: 44)
        content.imageProperties.reservedLayoutSize = CGSize(width: 60, height: 44)
        content.imageProperties.cornerRadius = 6
        cell.contentConfiguration = content
        cell.selectionStyle = .none
        return cell
    }

    override func tableView(
        _ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath
    ) {
        guard editingStyle == .delete else { return }
        do {
            try store.delete(cities[indexPath.row])
            cities.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            updateEmptyState()
        } catch {
            showError(error)
        }
    }
}

extension UIViewController {
    func showError(_ error: any Error) {
        let alert = UIAlertController(title: "That didn't work", message: error.localizedDescription, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

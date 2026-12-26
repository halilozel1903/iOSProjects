import UIKit

/// The list of saved places.
final class PlacesViewController: UITableViewController {
    private let store: PlaceStore
    private var places: [Place] = []

    init(store: PlaceStore) {
        self.store = store
        super.init(style: .plain)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Places"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Place")
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: UIAction { [unowned self] _ in
            show(MapViewController(store: store, place: nil), sender: self)
        })
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        do {
            places = try store.all()
        } catch {
            showError(error)
        }
        tableView.reloadData()
        updateEmptyState()
    }

    private func updateEmptyState() {
        guard places.isEmpty else {
            tableView.backgroundView = nil
            return
        }
        var empty = UIContentUnavailableConfiguration.empty()
        empty.image = UIImage(systemName: "mappin.and.ellipse")
        empty.text = "No places yet"
        empty.secondaryText = "Tap + and long press on the map."
        // Not contentUnavailableConfiguration: VoiceOver reads only what belongs to the table.
        tableView.backgroundView = UIContentUnavailableView(configuration: empty)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        places.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Place", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = places[indexPath.row].title
        content.secondaryText = places[indexPath.row].subtitle
        content.image = UIImage(systemName: "mappin.circle.fill")
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        show(MapViewController(store: store, place: places[indexPath.row]), sender: self)
    }

    override func tableView(
        _ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath
    ) {
        guard editingStyle == .delete else { return }
        do {
            try store.delete(places[indexPath.row])
            places.remove(at: indexPath.row)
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

import UIKit

/// A list with a search field. It finds "Istanbul" and "İstanbul" with the same text.
final class ViewController: UITableViewController {

    private let cities = [
        "Adana", "Ankara", "Antalya", "Bursa", "Çanakkale", "Diyarbakır", "Erzurum", "Eskişehir", "Gaziantep",
        "İstanbul", "İzmir", "Kayseri", "Konya", "Muğla", "Rize", "Samsun", "Trabzon", "Van",
    ]
    private lazy var results = cities

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Cities"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "City")
        let search = UISearchController()
        search.searchResultsUpdater = self
        search.obscuresBackgroundDuringPresentation = false
        search.searchBar.placeholder = "Search cities"
        navigationItem.searchController = search
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        results.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "City", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = results[indexPath.row]
        cell.contentConfiguration = content
        return cell
    }
}

extension ViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        let text = searchController.searchBar.text ?? ""
        results = text.isEmpty ? cities : cities.filter { $0.localizedStandardContains(text) }
        var empty = UIContentUnavailableConfiguration.search()
        empty.text = "No results for “\(text)”"
        // Not contentUnavailableConfiguration: VoiceOver reads only what belongs to the table.
        tableView.backgroundView = results.isEmpty ? UIContentUnavailableView(configuration: empty) : nil
        tableView.reloadData()
    }
}

import UIKit

/// Loads today's exchange rates from a JSON API.
final class ViewController: UITableViewController {

    private var rates: [(currency: String, rate: Double)] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "1 US dollar"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Rate")
        refreshControl = UIRefreshControl(frame: .zero, primaryAction: UIAction { [unowned self] _ in load() })
        load()
    }

    private func load() {
        Task {
            do {
                let latest = try await ExchangeRates.latest(base: "USD")
                rates = latest.rates.sorted { $0.key < $1.key }.map { ($0.key, $0.value) }
                navigationItem.prompt = "European Central Bank, \(latest.date)"
                tableView.backgroundView = nil
            } catch {
                rates = []
                showMessage(for: error)
            }
            refreshControl?.endRefreshing()
            tableView.reloadData()
        }
    }

    private func showMessage(for error: Error) {
        var configuration = UIContentUnavailableConfiguration.empty()
        configuration.image = UIImage(systemName: "wifi.slash")
        configuration.text = "The rates can't be loaded"
        configuration.secondaryText = error.localizedDescription
        configuration.button = .filled()
        configuration.button.title = "Try again"
        configuration.buttonProperties.primaryAction = UIAction { [unowned self] _ in load() }
        // Not contentUnavailableConfiguration: VoiceOver reads only what belongs to the table.
        tableView.backgroundView = UIContentUnavailableView(configuration: configuration)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        rates.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Rate", for: indexPath)
        let (currency, rate) = rates[indexPath.row]
        var content = UIListContentConfiguration.valueCell()
        content.text = Locale.current.localizedString(forCurrencyCode: currency) ?? currency
        content.secondaryText = "\(rate.formatted()) \(currency)"
        cell.contentConfiguration = content
        return cell
    }
}

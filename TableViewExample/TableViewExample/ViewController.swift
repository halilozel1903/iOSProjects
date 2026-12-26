import UIKit

struct Team {
    let name: String
    let year: Int
    let colors: [UIColor]

    static let all = [
        Team(name: "Beşiktaş", year: 1903, colors: [.black, .white]),
        Team(name: "Fenerbahçe", year: 1907, colors: [.systemYellow, .blue]),
        Team(name: "Galatasaray", year: 1905, colors: [.systemRed, .systemYellow]),
        Team(name: "Trabzonspor", year: 1967, colors: [.purple, .systemCyan]),
    ]

    /// A shield in the two colors of the club.
    var shield: UIImage? {
        UIImage(systemName: "shield.lefthalf.filled", withConfiguration: UIImage.SymbolConfiguration(paletteColors: colors))
    }
}

/// A list of clubs. A tap opens the details.
final class ViewController: UITableViewController {

    private let teams = Team.all

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Football clubs"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Team")
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        teams.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Team", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = teams[indexPath.row].name
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        show(TeamViewController(team: teams[indexPath.row]), sender: self)
    }
}

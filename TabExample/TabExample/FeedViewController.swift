import UIKit

/// Posts with buttons that vote.
final class FeedViewController: UITableViewController {
    private var points = Array(repeating: 10, count: 10)

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "Home"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Post")
        tableView.allowsSelection = false
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        points.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Post", for: indexPath)
        let row = indexPath.row
        var content = UIListContentConfiguration.subtitleCell()
        content.text = "Post \(row + 1)"
        content.secondaryText = "\(points[row]) points"
        content.image = UIImage(systemName: "doc.text.image")
        cell.contentConfiguration = content
        let votes = UIStackView(arrangedSubviews: [
            makeButton("arrow.up", label: "Vote up", row: row, change: 1),
            makeButton("arrow.down", label: "Vote down", row: row, change: -1),
        ])
        votes.frame.size = CGSize(width: 96, height: 44)
        votes.distribution = .fillEqually
        cell.accessoryView = votes
        return cell
    }

    private func makeButton(_ symbol: String, label: String, row: Int, change: Int) -> UIButton {
        let button = UIButton(primaryAction: UIAction(image: UIImage(systemName: symbol)) { [unowned self] _ in
            points[row] += change
            tableView.reconfigureRows(at: [IndexPath(row: row, section: 0)])
        })
        button.accessibilityLabel = label
        return button
    }
}

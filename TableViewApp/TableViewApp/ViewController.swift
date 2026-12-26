import UIKit

/// A table with large pictures and a caption on top of each.
final class ViewController: UITableViewController {

    private let photos = [("coins", "Coins"), ("earth", "Earth"), ("phone-receiver", "Phone"), ("prayer", "Prayer")]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Photos"
        tableView.rowHeight = 250
        tableView.separatorStyle = .none
        tableView.allowsSelection = false
        tableView.register(PhotoCell.self, forCellReuseIdentifier: "Photo")
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        photos.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Photo", for: indexPath)
        let (image, caption) = photos[indexPath.row]
        (cell as? PhotoCell)?.show(image: image, caption: caption)
        return cell
    }
}

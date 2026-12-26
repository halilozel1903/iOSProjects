import UIKit

struct Contact {
    let name: String
    let image: String
    let isOnline: Bool

    static let all = [
        ("Halil", true), ("İbrahim", false), ("Yusuf", false), ("Emre", true), ("Hüseyin", true),
        ("Enes", false), ("Sinan", false), ("Yakup", true), ("Adem", true), ("Mustafa", false),
    ].enumerated().map { Contact(name: $1.0, image: "man\($0 + 1)", isOnline: $1.1) }
}

/// Contacts with a cell class of its own.
final class ViewController: UITableViewController {

    private let contacts = Contact.all

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Contacts"
        tableView.register(ContactCell.self, forCellReuseIdentifier: "Contact")
        tableView.allowsSelection = false
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        contacts.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Contact", for: indexPath)
        (cell as? ContactCell)?.show(contacts[indexPath.row])
        return cell
    }
}

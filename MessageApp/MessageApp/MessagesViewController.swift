import UIKit

/// The messages, with a field for a new one on top of the keyboard.
final class MessagesViewController: UIViewController {
    private let store: MessageStore

    private let tableView = UITableView()

    private let messageField: UITextField = {
        let field = UITextField()
        field.placeholder = "Message"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    init(store: MessageStore) {
        self.store = store
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Messages"
        view.backgroundColor = .systemBackground
        navigationItem.prompt = "Say: Send a message with MessageApp"
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Message")
        messageField.delegate = self
        messageField.returnKeyType = .send
        let stack = UIStackView(arrangedSubviews: [tableView, messageField])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            stack.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor, constant: -8),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        store.onChange = { [weak self] in self?.tableView.reloadData() }
    }
}

extension MessagesViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        let message = (textField.text ?? "").trimmingCharacters(in: .whitespaces)
        if !message.isEmpty { store.send(message) }
        textField.text = nil
        return false
    }
}

extension MessagesViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        store.messages.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Message", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = store.messages[indexPath.row]
        content.image = UIImage(systemName: "bubble.right.fill")
        cell.contentConfiguration = content
        return cell
    }
}

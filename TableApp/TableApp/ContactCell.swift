import UIKit

final class ContactCell: UITableViewCell {
    private let photoView = UIImageView()
    private let nameLabel = UILabel()
    private let statusLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        photoView.contentMode = .scaleAspectFit
        nameLabel.font = .preferredFont(forTextStyle: .headline)
        statusLabel.font = .preferredFont(forTextStyle: .subheadline)

        let texts = UIStackView(arrangedSubviews: [nameLabel, statusLabel])
        texts.axis = .vertical
        texts.spacing = 2
        let stack = UIStackView(arrangedSubviews: [photoView, texts])
        stack.spacing = 16
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)
        // The table gives a new cell a height for a moment. This one may lose against it.
        let bottom = stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        bottom.priority = .defaultHigh
        NSLayoutConstraint.activate([
            photoView.widthAnchor.constraint(equalToConstant: 56),
            photoView.heightAnchor.constraint(equalToConstant: 56),
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            bottom,
            stack.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this cell in code")
    }

    func show(_ contact: Contact) {
        photoView.image = UIImage(named: contact.image)
        nameLabel.text = contact.name
        statusLabel.text = contact.isOnline ? "Online" : "Offline"
        statusLabel.textColor = contact.isOnline ? .systemGreen : .secondaryLabel
    }
}

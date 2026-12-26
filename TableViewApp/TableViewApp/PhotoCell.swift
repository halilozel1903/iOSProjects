import UIKit

final class PhotoCell: UITableViewCell {
    private let card = UIView()
    private let photoView = UIImageView()
    private let captionLabel = UILabel()
    private let shade = GradientView()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        card.backgroundColor = .systemTeal
        card.layer.cornerRadius = 16
        card.clipsToBounds = true
        photoView.contentMode = .scaleAspectFit
        captionLabel.font = .preferredFont(forTextStyle: .title2)
        captionLabel.textColor = .white

        contentView.addSubview(card)
        card.translatesAutoresizingMaskIntoConstraints = false
        for view in [photoView, shade, captionLabel] {
            view.translatesAutoresizingMaskIntoConstraints = false
            card.addSubview(view)
        }
        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            card.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            card.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            card.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor),
            photoView.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            photoView.topAnchor.constraint(equalTo: card.topAnchor, constant: 24),
            photoView.heightAnchor.constraint(equalToConstant: 128),
            shade.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            shade.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            shade.bottomAnchor.constraint(equalTo: card.bottomAnchor),
            shade.heightAnchor.constraint(equalToConstant: 80),
            captionLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            captionLabel.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -12),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this cell in code")
    }

    func show(image: String, caption: String) {
        photoView.image = UIImage(named: image)
        captionLabel.text = caption
    }
}

/// Gets darker towards the bottom, so the white caption can be read on every picture.
final class GradientView: UIView {
    override class var layerClass: AnyClass { CAGradientLayer.self }

    override init(frame: CGRect) {
        super.init(frame: frame)
        (layer as? CAGradientLayer)?.colors = [UIColor.clear.cgColor, UIColor.black.withAlphaComponent(0.7).cgColor]
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this view in code")
    }
}

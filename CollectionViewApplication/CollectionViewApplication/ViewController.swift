import UIKit

struct Place: Hashable {
    let name: String
    let image: String

    static let istanbul = [
        Place(name: "Süleymaniye Mosque", image: "image1"),
        Place(name: "Maiden's Tower", image: "image2"),
        Place(name: "Rumeli Fortress", image: "image3"),
        Place(name: "Fatih Sultan Mehmet Bridge", image: "image4"),
        Place(name: "Yıldız Park", image: "image5"),
        Place(name: "Beylerbeyi Palace", image: "image6"),
        Place(name: "Galata Tower", image: "image7"),
        Place(name: "Princes' Islands", image: "image8"),
    ]
}

/// Places of Istanbul in two columns. A tap opens the photo on a screen of its own.
final class ViewController: UICollectionViewController {

    private let places = Place.istanbul
    private let registration = UICollectionView.CellRegistration<PlaceCell, Place> { cell, _, place in
        cell.show(place)
    }

    init() {
        super.init(collectionViewLayout: UICollectionViewFlowLayout())
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Istanbul"
        navigationController?.navigationBar.prefersLargeTitles = true
    }

    /// A flow layout has fixed sizes, so they are worked out again when the width changes.
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        guard let layout = collectionViewLayout as? UICollectionViewFlowLayout else { return }
        let spacing = 12.0
        let columns = traitCollection.verticalSizeClass == .compact ? 4.0 : 2.0
        let width = view.safeAreaLayoutGuide.layoutFrame.width - spacing * (columns + 1)
        layout.itemSize = CGSize(width: (width / columns).rounded(.down), height: 190)
        layout.minimumInteritemSpacing = spacing
        layout.minimumLineSpacing = spacing
        layout.sectionInset = UIEdgeInsets(top: spacing, left: spacing, bottom: spacing, right: spacing)
    }

    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        places.count
    }

    override func collectionView(
        _ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        collectionView.dequeueConfiguredReusableCell(using: registration, for: indexPath, item: places[indexPath.item])
    }

    override func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        show(DetailViewController(place: places[indexPath.item]), sender: self)
    }
}

final class PlaceCell: UICollectionViewCell {
    private let imageView = UIImageView()
    private let label = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        imageView.setContentCompressionResistancePriority(.defaultLow, for: .vertical)
        imageView.setContentHuggingPriority(.defaultLow, for: .vertical)
        label.font = .preferredFont(forTextStyle: .subheadline)
        let stack = UIStackView(arrangedSubviews: [imageView, label])
        stack.axis = .vertical
        stack.spacing = 6
        stack.frame = contentView.bounds
        stack.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        contentView.addSubview(stack)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this cell in code")
    }

    func show(_ place: Place) {
        imageView.image = UIImage(named: place.image)
        label.text = place.name
        isAccessibilityElement = true
        accessibilityLabel = place.name
    }
}

final class DetailViewController: UIViewController {
    private let place: Place

    init(place: Place) {
        self.place = place
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = place.name
        navigationItem.largeTitleDisplayMode = .never
        view.backgroundColor = .systemBackground
        let imageView = UIImageView(image: UIImage(named: place.image))
        imageView.contentMode = .scaleAspectFit
        imageView.frame = view.bounds
        imageView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(imageView)
    }
}

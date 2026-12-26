import UIKit

/// A grid with three columns, made with a compositional layout and a diffable data source.
final class ViewController: UICollectionViewController {

    private let symbols = [
        "sun.max.fill", "moon.stars.fill", "cloud.rain.fill", "bolt.fill", "snowflake", "flame.fill",
        "leaf.fill", "tree.fill", "pawprint.fill", "fish.fill", "bird.fill", "ladybug.fill",
        "car.fill", "bicycle", "airplane", "ferry.fill", "tram.fill", "sailboat.fill",
        "book.fill", "camera.fill", "gamecontroller.fill", "headphones", "guitars.fill", "paintbrush.fill",
    ]
    private lazy var dataSource = makeDataSource()

    init() {
        super.init(collectionViewLayout: Self.makeLayout())
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Symbols"
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Shuffle", primaryAction: UIAction { [unowned self] _ in show(symbols.shuffled()) }
        )
        show(symbols)
    }

    /// The data source compares the new order with the old one and animates the difference.
    private func show(_ symbols: [String]) {
        var snapshot = NSDiffableDataSourceSnapshot<Int, String>()
        snapshot.appendSections([0])
        snapshot.appendItems(symbols)
        dataSource.apply(snapshot)
    }

    private static func makeLayout() -> UICollectionViewLayout {
        let item = NSCollectionLayoutItem(
            layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
        )
        // The height depends on the width, so the tiles keep their shape on every screen.
        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalWidth(0.33)),
            repeatingSubitem: item,
            count: 3
        )
        group.interItemSpacing = .fixed(12)
        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = 12
        section.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 16, bottom: 16, trailing: 16)
        return UICollectionViewCompositionalLayout(section: section)
    }

    private func makeDataSource() -> UICollectionViewDiffableDataSource<Int, String> {
        let colors: [UIColor] = [.systemRed, .systemOrange, .systemGreen, .systemTeal, .systemBlue, .systemPurple]
        let order = symbols
        let registration = UICollectionView.CellRegistration<UICollectionViewCell, String> { cell, _, symbol in
            var background = UIBackgroundConfiguration.listCell()
            background.cornerRadius = 16
            background.backgroundColor = colors[(order.firstIndex(of: symbol) ?? 0) / 4]
            background.image = UIImage(
                systemName: symbol, withConfiguration: UIImage.SymbolConfiguration(pointSize: 40)
            )?.withTintColor(.white, renderingMode: .alwaysOriginal)
            background.imageContentMode = .center
            cell.backgroundConfiguration = background
            cell.isAccessibilityElement = true
            cell.accessibilityLabel = symbol
        }
        return UICollectionViewDiffableDataSource(collectionView: collectionView) { collectionView, indexPath, symbol in
            collectionView.dequeueConfiguredReusableCell(using: registration, for: indexPath, item: symbol)
        }
    }
}

import UIKit

enum QuickAction: String, CaseIterable {
    case compose, search, favorites, share

    var title: String { rawValue.capitalized }

    var symbol: String {
        switch self {
        case .compose: "square.and.pencil"
        case .search: "magnifyingglass"
        case .favorites: "heart"
        case .share: "square.and.arrow.up"
        }
    }

    @MainActor
    var shortcutItem: UIApplicationShortcutItem {
        UIApplicationShortcutItem(
            type: rawValue, localizedTitle: title, localizedSubtitle: nil,
            icon: UIApplicationShortcutIcon(systemImageName: symbol)
        )
    }
}

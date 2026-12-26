import UIKit

/// Five tabs with system icons. The second one has a badge.
final class TabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        let tabs = [
            ("Home", "house"), ("Search", "magnifyingglass"), ("Add", "plus.circle"), ("Likes", "heart"), ("Profile", "person"),
        ]
        viewControllers = tabs.enumerated().map { index, tab in
            let controller = UINavigationController(rootViewController: PageViewController(name: tab.0, symbol: tab.1))
            controller.tabBarItem = UITabBarItem(title: tab.0, image: UIImage(systemName: tab.1), tag: index)
            return controller
        }
        viewControllers?[3].tabBarItem.badgeValue = "3"
    }
}

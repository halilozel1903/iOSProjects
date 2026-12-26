import UIKit

/// A tab bar with its own colors. Each tab has its own type of controller.
final class TabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        let feed = UINavigationController(rootViewController: FeedViewController())
        feed.tabBarItem = UITabBarItem(title: "Home", image: UIImage(systemName: "house"), tag: 0)
        let profile = UINavigationController(rootViewController: ProfileViewController())
        profile.tabBarItem = UITabBarItem(title: "Profile", image: UIImage(systemName: "person"), tag: 1)
        viewControllers = [feed, profile]
        tabBar.tintColor = .systemPurple
    }
}

import UIKit

final class PageViewController: UIViewController {
    private let name: String
    private let symbol: String

    init(name: String, symbol: String) {
        self.name = name
        self.symbol = symbol
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = name
        view.backgroundColor = .systemBackground
        var content = UIContentUnavailableConfiguration.empty()
        content.image = UIImage(systemName: symbol)
        content.text = "\(name) screen"
        contentUnavailableConfiguration = content
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // Someone who opens the tab has seen what is new.
        navigationController?.tabBarItem.badgeValue = nil
    }
}

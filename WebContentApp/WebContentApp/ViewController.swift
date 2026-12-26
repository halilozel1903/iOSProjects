import UIKit
import WebKit

/// Shows HTML that is part of the app, and talks to it with JavaScript.
final class ViewController: UIViewController {

    private let webView = WKWebView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "HTML in the app"
        view.backgroundColor = .systemBackground
        webView.frame = view.bounds
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.isOpaque = false
        view.addSubview(webView)
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Count", primaryAction: UIAction { [unowned self] _ in
            count()
        })
        guard let page = Bundle.main.url(forResource: "page", withExtension: "html") else { return }
        webView.loadFileURL(page, allowingReadAccessTo: page.deletingLastPathComponent())
    }

    /// Runs a function of the page and shows what it returns.
    private func count() {
        Task {
            let result = try? await webView.evaluateJavaScript("countItems()") as? Int
            title = result.map { "The list has \($0) items" } ?? "The page didn't answer"
        }
    }
}

import UIKit
import WebKit

/// Shows a web page with a progress bar.
final class ViewController: UIViewController {

    private let webView = WKWebView()
    private let progressView = UIProgressView(progressViewStyle: .bar)
    private var observations: [NSKeyValueObservation] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        for subview in [webView, progressView] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }
        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            progressView.topAnchor.constraint(equalTo: webView.topAnchor),
            progressView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            progressView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
        // The web view reports its progress and title with key-value observing, on the main thread.
        observations = [
            webView.observe(\.estimatedProgress) { [weak self] webView, _ in
                MainActor.assumeIsolated {
                    self?.progressView.progress = Float(webView.estimatedProgress)
                    self?.progressView.isHidden = webView.estimatedProgress == 1
                }
            },
            webView.observe(\.title) { [weak self] webView, _ in
                MainActor.assumeIsolated { self?.title = webView.title }
            },
        ]
        webView.navigationDelegate = self
        webView.load(URLRequest(url: URL(string: "https://www.swift.org")!))
    }

    private func showProblem(_ error: any Error) {
        // Tapping a second link cancels the first one. That is no problem.
        guard (error as? URLError)?.code != .cancelled else { return }
        progressView.isHidden = true
        let alert = UIAlertController(title: "The page can't be loaded", message: error.localizedDescription, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension ViewController: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: any Error) {
        showProblem(error)
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: any Error) {
        showProblem(error)
    }
}

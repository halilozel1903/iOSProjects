import UIKit
import WebKit

/// A small browser with an address field, back and forward.
final class ViewController: UIViewController {

    private let webView = WKWebView()

    private let addressField: UITextField = {
        let field = UITextField()
        field.borderStyle = .roundedRect
        field.placeholder = "Address"
        field.keyboardType = .URL
        field.textContentType = .URL
        field.autocapitalizationType = .none
        field.autocorrectionType = .no
        field.returnKeyType = .go
        field.clearButtonMode = .whileEditing
        return field
    }()

    private lazy var backItem = UIBarButtonItem(
        title: "Back", image: UIImage(systemName: "chevron.backward"), target: webView, action: #selector(WKWebView.goBack)
    )

    private lazy var forwardItem = UIBarButtonItem(
        title: "Forward", image: UIImage(systemName: "chevron.forward"), target: webView, action: #selector(WKWebView.goForward)
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        addressField.delegate = self
        webView.navigationDelegate = self
        let stack = UIStackView(arrangedSubviews: [addressField, webView])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            stack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
        title = "Browser"
        toolbarItems = [backItem, .flexibleSpace(), forwardItem]
        navigationController?.isToolbarHidden = false
        updateButtons()
        open("www.apple.com")
    }

    /// People leave out the scheme, so `https` is added when it is missing.
    private func open(_ address: String) {
        let address = address.trimmingCharacters(in: .whitespaces)
        guard let url = URL(string: address.contains("://") ? address : "https://\(address)"), url.host() != nil else {
            title = "This is not an address"
            return
        }
        webView.load(URLRequest(url: url))
    }

    private func updateButtons() {
        backItem.isEnabled = webView.canGoBack
        forwardItem.isEnabled = webView.canGoForward
    }
}

extension ViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        open(textField.text ?? "")
        return true
    }
}

extension ViewController: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didCommit navigation: WKNavigation!) {
        // A page that arrives late must not replace the address someone is typing.
        if !addressField.isEditing {
            addressField.text = webView.url?.absoluteString
        }
        updateButtons()
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        title = webView.title
        updateButtons()
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: any Error) {
        guard (error as? URLError)?.code != .cancelled else { return }
        title = error.localizedDescription
    }
}

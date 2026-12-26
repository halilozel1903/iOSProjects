import UIKit

/// Shows a text in two languages. The translations are in `Localizable.xcstrings`.
final class ViewController: UIViewController {

    private let languages = [(code: "en", name: "English"), (code: "tr", name: "Türkçe")]

    private let greetingLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let textLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    // The title changes, so it is only in the configuration. VoiceOver would keep reading the title of the action.
    private lazy var settingsButton = UIButton(
        configuration: .filled(), primaryAction: UIAction { [unowned self] _ in openSettings() }
    )

    private lazy var picker = UISegmentedControl(frame: .zero, actions: languages.map { language in
        UIAction(title: language.name) { [unowned self] _ in show(language.code) }
    })

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Languages"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [picker, greetingLabel, textLabel, settingsButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        // The language that iOS picked for this app.
        let current = Bundle.main.preferredLocalizations.first ?? "en"
        picker.selectedSegmentIndex = languages.firstIndex { $0.code == current } ?? 0
        show(languages[picker.selectedSegmentIndex].code)
    }

    /// iOS picks the language of an app when it starts. To preview another one, read its folder in the bundle.
    private func show(_ code: String) {
        guard let path = Bundle.main.path(forResource: code, ofType: "lproj"), let bundle = Bundle(path: path) else { return }
        greetingLabel.text = String(localized: "greeting", bundle: bundle)
        textLabel.text = String(localized: "explanation", bundle: bundle)
        settingsButton.configuration?.title = String(localized: "settings", bundle: bundle)
    }

    private func openSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(url)
    }
}

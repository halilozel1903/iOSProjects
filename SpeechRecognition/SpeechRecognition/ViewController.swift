import AVFoundation
import UIKit

/// Reads a text aloud and marks the word it is saying.
final class ViewController: UIViewController {

    private let synthesizer = AVSpeechSynthesizer()
    private let text = "The quick brown fox jumps over the lazy dog. Then it takes a nap in the warm afternoon sun."

    private let textLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title1)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    // The title changes, so it is only in the configuration. VoiceOver would keep reading the title of the action.
    private lazy var playButton = UIButton(
        configuration: .filled(), primaryAction: UIAction { [unowned self] _ in togglePlaying() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        playButton.configuration?.title = "Read aloud"
        title = "Text to speech"
        view.backgroundColor = .systemBackground
        textLabel.text = text
        synthesizer.delegate = self
        let stack = UIStackView(arrangedSubviews: [textLabel, playButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }

    private func togglePlaying() {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        } else {
            let utterance = AVSpeechUtterance(string: text)
            utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
            synthesizer.speak(utterance)
            playButton.configuration?.title = "Stop"
        }
    }

    private func mark(_ range: NSRange) {
        guard synthesizer.isSpeaking else { return }
        let marked = NSMutableAttributedString(string: text)
        marked.addAttribute(.backgroundColor, value: UIColor.systemYellow, range: range)
        marked.addAttribute(.foregroundColor, value: UIColor.black, range: range)
        textLabel.attributedText = marked
    }

    private func finish() {
        textLabel.attributedText = nil
        textLabel.text = text
        playButton.configuration?.title = "Read aloud"
    }
}

// The synthesizer doesn't promise to call its delegate on the main thread.
extension ViewController: AVSpeechSynthesizerDelegate {
    nonisolated func speechSynthesizer(
        _ synthesizer: AVSpeechSynthesizer, willSpeakRangeOfSpeechString range: NSRange, utterance: AVSpeechUtterance
    ) {
        Task { @MainActor in mark(range) }
    }

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        Task { @MainActor in finish() }
    }

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        Task { @MainActor in finish() }
    }
}

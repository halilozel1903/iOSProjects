import AVFoundation
import Speech
import UIKit

/// Turns an audio file into text. The file is made by the speech synthesizer when the app starts.
final class ViewController: UIViewController {

    private static let sentence = "Swift is a powerful and intuitive programming language."

    private let synthesizer = AVSpeechSynthesizer()
    private var task: SFSpeechRecognitionTask?

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "The text in the audio file"
        label.font = .preferredFont(forTextStyle: .headline)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let textLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title3)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var transcribeButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Transcribe") { [unowned self] _ in transcribe() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Audio to text"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [titleLabel, textLabel, transcribeButton])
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

    private func transcribe() {
        transcribeButton.isEnabled = false
        textLabel.text = "Listening …"
        Task {
            textLabel.text = await recognizedText()
            transcribeButton.isEnabled = true
        }
    }

    private func recognizedText() async -> String {
        let status = await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { @Sendable in continuation.resume(returning: $0) }
        }
        guard status == .authorized else { return "Allow speech recognition in the Settings app." }
        guard let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "en-US")), recognizer.isAvailable else {
            return "Speech recognition is not available right now."
        }
        do {
            let request = SFSpeechURLRecognitionRequest(url: try await makeRecording())
            request.shouldReportPartialResults = false
            return try await withCheckedThrowingContinuation { continuation in
                var finished = false
                task = recognizer.recognitionTask(with: request) { result, error in
                    // The recognizer can call back more than once. A continuation can't.
                    guard !finished else { return }
                    if let error {
                        finished = true
                        continuation.resume(throwing: error)
                    } else if let result, result.isFinal {
                        finished = true
                        continuation.resume(returning: result.bestTranscription.formattedString)
                    }
                }
            }
        } catch {
            return error.localizedDescription
        }
    }

    /// Writes the spoken sentence to a file.
    private func makeRecording() async throws -> URL {
        let url = FileManager.default.temporaryDirectory.appending(path: "sentence.caf")
        try? FileManager.default.removeItem(at: url)
        let utterance = AVSpeechUtterance(string: Self.sentence)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        let recording = Recording(url: url)
        await withCheckedContinuation { continuation in
            synthesizer.write(utterance) { @Sendable buffer in
                if recording.append(buffer) { continuation.resume() }
            }
        }
        return url
    }
}

/// Collects the buffers of the synthesizer in a file. The synthesizer calls it from one queue at a time.
private final class Recording: @unchecked Sendable {
    private let url: URL
    private var file: AVAudioFile?
    private var finished = false

    init(url: URL) {
        self.url = url
    }

    /// Returns true once, for the empty buffer at the end.
    func append(_ buffer: AVAudioBuffer) -> Bool {
        guard !finished, let buffer = buffer as? AVAudioPCMBuffer else { return false }
        guard buffer.frameLength > 0 else {
            finished = true
            file = nil
            return true
        }
        if file == nil {
            file = try? AVAudioFile(
                forWriting: url, settings: buffer.format.settings,
                commonFormat: buffer.format.commonFormat, interleaved: buffer.format.isInterleaved
            )
        }
        try? file?.write(from: buffer)
        return false
    }
}

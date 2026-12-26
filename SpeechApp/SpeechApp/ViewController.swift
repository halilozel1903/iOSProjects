import AVFoundation
import Speech
import UIKit

/// Writes down what you say while you say it.
final class ViewController: UIViewController {

    private let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "en-US"))
    private let audioEngine = AVAudioEngine()
    private var request: SFSpeechAudioBufferRecognitionRequest?
    private var task: SFSpeechRecognitionTask?

    private let textLabel: UILabel = {
        let label = UILabel()
        label.text = "Tap the button and say something"
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    // The title changes, so it is only in the configuration. VoiceOver would keep reading the title of the action.
    private lazy var recordButton = UIButton(
        configuration: .filled(), primaryAction: UIAction { [unowned self] _ in toggle() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        recordButton.configuration?.title = "Start"
        title = "Dictation"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [textLabel, recordButton])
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

    private func toggle() {
        if audioEngine.isRunning {
            stop()
        } else {
            Task { await start() }
        }
    }

    private func start() async {
        let speech = await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { @Sendable in continuation.resume(returning: $0) }
        }
        guard speech == .authorized, await AVAudioApplication.requestRecordPermission() else {
            textLabel.text = "Allow the microphone and speech recognition in the Settings app."
            return
        }
        guard let recognizer, recognizer.isAvailable else {
            textLabel.text = "Speech recognition is not available right now."
            return
        }
        do {
            try listen(with: recognizer)
            textLabel.text = "Listening …"
            recordButton.configuration?.title = "Stop"
        } catch {
            stop()
            textLabel.text = error.localizedDescription
        }
    }

    private func listen(with recognizer: SFSpeechRecognizer) throws {
        let session = AVAudioSession.sharedInstance()
        try session.setCategory(.record, mode: .measurement, options: .duckOthers)
        try session.setActive(true, options: .notifyOthersOnDeactivation)

        // A request can be used only once.
        let request = SFSpeechAudioBufferRecognitionRequest()
        request.shouldReportPartialResults = true
        self.request = request

        let input = audioEngine.inputNode
        let format = input.outputFormat(forBus: 0)
        guard format.sampleRate > 0, format.channelCount > 0 else { throw MicrophoneError() }
        // The audio thread calls this block, not the main thread.
        nonisolated(unsafe) let target = request
        input.installTap(onBus: 0, bufferSize: 1024, format: format) { @Sendable buffer, _ in target.append(buffer) }
        audioEngine.prepare()
        try audioEngine.start()

        task = recognizer.recognitionTask(with: request) { [weak self] result, error in
            if let result { self?.textLabel.text = result.bestTranscription.formattedString }
            if error != nil || result?.isFinal == true { self?.stop() }
        }
    }

    private func stop() {
        audioEngine.stop()
        audioEngine.inputNode.removeTap(onBus: 0)
        request?.endAudio()
        request = nil
        task = nil
        recordButton.configuration?.title = "Start"
    }
}

struct MicrophoneError: LocalizedError {
    var errorDescription: String? { "There is no microphone." }
}

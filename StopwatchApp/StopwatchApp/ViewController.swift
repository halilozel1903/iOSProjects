import UIKit

/// A stopwatch with laps. It measures time with a clock, because a timer alone runs late.
final class ViewController: UIViewController {

    private let clock = ContinuousClock()
    private var startedAt: ContinuousClock.Instant?
    private var earlier = Duration.zero
    private var laps: [Duration] = []
    private var displayLink: CADisplayLink?

    private let timeLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let lapsLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    // The titles change, so they are only in the configurations. VoiceOver would keep reading the title of the action.
    private lazy var startButton = UIButton(
        configuration: .filled(), primaryAction: UIAction { [unowned self] _ in startOrStop() }
    )

    private lazy var lapButton = UIButton(
        configuration: .filled(), primaryAction: UIAction { [unowned self] _ in lapOrReset() }
    )

    private var elapsed: Duration {
        earlier + (startedAt.map { clock.now - $0 } ?? .zero)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Stopwatch"
        view.backgroundColor = .systemBackground
        timeLabel.font = .monospacedDigitSystemFont(ofSize: 64, weight: .thin)
        lapsLabel.font = .monospacedDigitSystemFont(ofSize: 17, weight: .regular)
        let buttons = UIStackView(arrangedSubviews: [lapButton, startButton])
        buttons.spacing = 16
        buttons.distribution = .fillEqually
        let stack = UIStackView(arrangedSubviews: [timeLabel, buttons, lapsLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        update()
    }

    private func startOrStop() {
        if startedAt == nil {
            startedAt = clock.now
            // Calls back once per frame of the screen.
            displayLink = CADisplayLink(target: self, selector: #selector(showTime))
            displayLink?.add(to: .main, forMode: .common)
        } else {
            earlier = elapsed
            startedAt = nil
            displayLink?.invalidate()
            displayLink = nil
        }
        update()
    }

    private func lapOrReset() {
        if startedAt == nil {
            earlier = .zero
            laps = []
        } else {
            laps.append(elapsed)
        }
        update()
    }

    @objc private func showTime() {
        timeLabel.text = Self.text(elapsed)
    }

    /// The buttons and the laps change only after a tap, so they are not set again for every frame.
    private func update() {
        showTime()
        lapsLabel.text = laps.enumerated().reversed()
            .map { "Lap \($0.offset + 1)   \(Self.text($0.element))" }.joined(separator: "\n")
        startButton.configuration?.title = startedAt == nil ? "Start" : "Stop"
        lapButton.configuration?.title = startedAt == nil ? "Reset" : "Lap"
        lapButton.isEnabled = startedAt != nil || earlier > .zero
    }

    private static func text(_ duration: Duration) -> String {
        duration.formatted(.time(pattern: .minuteSecond(padMinuteToLength: 2, fractionalSecondsLength: 2)))
    }
}

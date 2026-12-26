import UIKit

/// A countdown that can be paused, made longer or shorter, and reset.
final class ViewController: UIViewController {

    private static let startTime = 10
    private var timer: Timer?

    private var time = startTime {
        didSet { showTime() }
    }

    private let iconLabel: UILabel = {
        let label = UILabel()
        label.text = "💣"
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let timeLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var minusButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "-10") { [unowned self] _ in change(by: -10) }
    )

    private lazy var plusButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "+10") { [unowned self] _ in change(by: 10) }
    )

    // The title changes, so it is only in the configuration. VoiceOver would keep reading the title of the action.
    private lazy var playButton = UIButton(
        configuration: .filled(), primaryAction: UIAction { [unowned self] _ in toggle() }
    )

    private lazy var resetButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Reset") { [unowned self] _ in reset() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Bomb Timer"
        view.backgroundColor = .systemBackground
        iconLabel.font = .systemFont(ofSize: 96)
        timeLabel.font = .monospacedDigitSystemFont(ofSize: 72, weight: .bold)
        let buttons = UIStackView(arrangedSubviews: [minusButton, playButton, plusButton])
        buttons.spacing = 8
        buttons.distribution = .fillEqually
        let stack = UIStackView(arrangedSubviews: [iconLabel, timeLabel, buttons, resetButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        showTime()
    }

    private func toggle() {
        if timer == nil, time > 0 {
            timer = .scheduledTimer(timeInterval: 1, target: self, selector: #selector(tick), userInfo: nil, repeats: true)
        } else {
            stop()
        }
        showTime()
    }

    /// A repeating timer runs until it is invalidated, even when nothing keeps a reference to it.
    private func stop() {
        timer?.invalidate()
        timer = nil
    }

    @objc private func tick() {
        time -= 1
        if time == 0 {
            stop()
            showTime()
        }
    }

    private func change(by seconds: Int) {
        time = max(0, time + seconds)
        if time == 0 { stop() }
        showTime()
    }

    private func reset() {
        stop()
        time = Self.startTime
    }

    private func showTime() {
        timeLabel.text = String(time)
        iconLabel.text = time == 0 ? "💥" : "💣"
        playButton.configuration?.title = timer == nil ? "Start" : "Pause"
        playButton.isEnabled = time > 0
    }
}

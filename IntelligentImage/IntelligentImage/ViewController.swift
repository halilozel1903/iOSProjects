import CoreML
import PhotosUI
import UIKit
import Vision

/// Tells what a photo shows, with a Core ML model that knows 205 kinds of places.
final class ViewController: UIViewController {

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title3)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private lazy var photoButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Choose a photo") { [unowned self] _ in choosePhoto() }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "What place is this?"
        view.backgroundColor = .systemBackground
        let stack = UIStackView(arrangedSubviews: [imageView, resultLabel, photoButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        imageView.heightAnchor.constraint(equalToConstant: 320).isActive = true
        Task { await loadExample() }
    }

    /// A photo to start with, from Lorem Picsum.
    private func loadExample() async {
        resultLabel.text = "Loading an example …"
        do {
            let (data, _) = try await URLSession.shared.data(from: URL(string: "https://picsum.photos/id/1015/900/600")!)
            show(data)
        } catch {
            resultLabel.text = "Choose a photo of a place"
        }
    }

    private func classify() {
        guard let image = imageView.image?.cgImage else { return }
        resultLabel.text = "Looking …"
        Task {
            do {
                let places = try await PlaceClassifier.classify(image)
                resultLabel.text = places
                    .map { "\($0.name): \($0.confidence.formatted(.percent.precision(.fractionLength(0))))" }
                    .joined(separator: "\n")
            } catch {
                resultLabel.text = error.localizedDescription
            }
        }
    }

    private func choosePhoto() {
        var configuration = PHPickerConfiguration()
        configuration.filter = .images
        let picker = PHPickerViewController(configuration: configuration)
        picker.delegate = self
        present(picker, animated: true)
    }

    private func show(_ data: Data?) {
        guard let image = data.flatMap(UIImage.init(data:)) else { return }
        // Drawing the photo again applies its rotation, which a `CGImage` doesn't know about.
        let size = CGSize(width: 800, height: 800 * image.size.height / image.size.width)
        imageView.image = UIGraphicsImageRenderer(size: size).image { _ in image.draw(in: CGRect(origin: .zero, size: size)) }
        classify()
    }
}

extension ViewController: PHPickerViewControllerDelegate {
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        dismiss(animated: true)
        guard let provider = results.first?.itemProvider else { return }
        _ = provider.loadDataRepresentation(for: .image) { @Sendable data, _ in
            Task { @MainActor in self.show(data) }
        }
    }
}

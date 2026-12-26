import PhotosUI
import UIKit

/// The form for a new city, with a photo from the library.
final class NewPlaceViewController: UIViewController {
    private let store: PlaceStore
    private var imageData: Data?

    private let nameField: UITextField = {
        let field = UITextField()
        field.placeholder = "City"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private let countryField: UITextField = {
        let field = UITextField()
        field.placeholder = "Country"
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        return field
    }()

    private lazy var photoButton = UIButton(
        configuration: .filled(), primaryAction: UIAction(title: "Choose a photo") { [unowned self] _ in choosePhoto() }
    )

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    init(store: PlaceStore) {
        self.store = store
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "New city"
        view.backgroundColor = .systemBackground
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .save, primaryAction: UIAction { [unowned self] _ in
            save()
        })
        let stack = UIStackView(arrangedSubviews: [nameField, countryField, photoButton, imageView])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        imageView.heightAnchor.constraint(lessThanOrEqualToConstant: 240).isActive = true
    }

    private func save() {
        let name = (nameField.text ?? "").trimmingCharacters(in: .whitespaces)
        guard !name.isEmpty else {
            nameField.becomeFirstResponder()
            return
        }
        do {
            try store.add(name: name, country: countryField.text ?? "", image: imageData)
            navigationController?.popViewController(animated: true)
        } catch {
            showError(error)
        }
    }

    /// The system picker runs outside the app, so it needs no permission.
    private func choosePhoto() {
        var configuration = PHPickerConfiguration()
        configuration.filter = .images
        let picker = PHPickerViewController(configuration: configuration)
        picker.delegate = self
        present(picker, animated: true)
    }

    private func show(_ data: Data?) {
        // A photo from the camera is large. The list needs only a small one.
        guard let image = data.flatMap(UIImage.init(data:)) else { return }
        let small = image.preparingThumbnail(of: CGSize(width: 800, height: 800 * image.size.height / image.size.width))
        imageView.image = small
        imageData = small?.jpegData(compressionQuality: 0.8)
    }
}

extension NewPlaceViewController: PHPickerViewControllerDelegate {
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        dismiss(animated: true)
        guard let provider = results.first?.itemProvider else { return }
        provider.loadDataRepresentation(for: .image) { @Sendable data, _ in
            Task { @MainActor [weak self] in self?.show(data) }
        }
    }
}

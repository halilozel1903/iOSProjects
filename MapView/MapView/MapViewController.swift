import MapKit
import UIKit

/// Shows a saved place, or lets the user pick a new one with a long press.
final class MapViewController: UIViewController {
    private let store: PlaceStore
    private let place: Place?
    private let mapView = MKMapView()
    private let locationManager = CLLocationManager()

    init(store: PlaceStore, place: Place?) {
        self.store = store
        self.place = place
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("The app creates this controller in code")
    }

    override func loadView() {
        view = mapView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.largeTitleDisplayMode = .never
        mapView.delegate = self
        if let place {
            title = place.title
            let pin = MKPointAnnotation()
            pin.coordinate = CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude)
            pin.title = place.title
            pin.subtitle = place.subtitle
            mapView.addAnnotation(pin)
            show(pin.coordinate)
        } else {
            title = "Long press to add"
            mapView.addGestureRecognizer(UILongPressGestureRecognizer(target: self, action: #selector(longPressed)))
            mapView.showsUserLocation = true
            locationManager.delegate = self
            locationManager.requestWhenInUseAuthorization()
        }
    }

    private func show(_ coordinate: CLLocationCoordinate2D) {
        mapView.region = MKCoordinateRegion(center: coordinate, latitudinalMeters: 3_000, longitudinalMeters: 3_000)
    }

    @objc private func longPressed(_ recognizer: UILongPressGestureRecognizer) {
        guard recognizer.state == .began else { return }
        askForName(at: mapView.convert(recognizer.location(in: mapView), toCoordinateFrom: mapView))
    }

    private func askForName(at coordinate: CLLocationCoordinate2D) {
        let alert = UIAlertController(title: "New place", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.placeholder = "Name" }
        alert.addTextField { $0.placeholder = "Comment" }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Save", style: .default) { [weak self, weak alert] _ in
            let name = alert?.textFields?.first?.text ?? ""
            self?.save(
                name: name.isEmpty ? "Place without a name" : name,
                comment: alert?.textFields?.last?.text ?? "",
                coordinate: coordinate
            )
        })
        present(alert, animated: true)
    }

    private func save(name: String, comment: String, coordinate: CLLocationCoordinate2D) {
        do {
            try store.add(title: name, comment: comment, latitude: coordinate.latitude, longitude: coordinate.longitude)
            navigationController?.popViewController(animated: true)
        } catch {
            showError(error)
        }
    }
}

extension MapViewController: @preconcurrency CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        guard [.authorizedWhenInUse, .authorizedAlways].contains(manager.authorizationStatus) else { return }
        manager.requestLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.last { show(location.coordinate) }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        // The map works without a location, it only starts somewhere else.
    }
}

extension MapViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, viewFor annotation: any MKAnnotation) -> MKAnnotationView? {
        guard annotation is MKPointAnnotation else { return nil }
        let pin = MKMarkerAnnotationView(annotation: annotation, reuseIdentifier: nil)
        pin.canShowCallout = true
        pin.rightCalloutAccessoryView = UIButton(type: .detailDisclosure)
        return pin
    }

    /// The button of the pin opens directions in Apple Maps.
    func mapView(_ mapView: MKMapView, annotationView: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
        guard let annotation = annotationView.annotation else { return }
        let item = MKMapItem(placemark: MKPlacemark(coordinate: annotation.coordinate))
        item.name = annotation.title ?? nil
        item.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving])
    }
}

import MapKit
import UIKit

/// A map with a pin. A long press adds another one.
final class ViewController: UIViewController {

    private let mapView = MKMapView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Map"
        mapView.frame = view.bounds
        mapView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(mapView)

        let istanbul = CLLocationCoordinate2D(latitude: 41.0082, longitude: 28.9784)
        mapView.region = MKCoordinateRegion(center: istanbul, latitudinalMeters: 20_000, longitudinalMeters: 20_000)
        addPin(at: istanbul, title: "Istanbul", subtitle: "Hagia Sophia")
        mapView.addGestureRecognizer(UILongPressGestureRecognizer(target: self, action: #selector(longPressed)))
    }

    @objc private func longPressed(_ recognizer: UILongPressGestureRecognizer) {
        // The recognizer calls again while the finger moves. Only the start counts.
        guard recognizer.state == .began else { return }
        let coordinate = mapView.convert(recognizer.location(in: mapView), toCoordinateFrom: mapView)
        let subtitle = [coordinate.latitude, coordinate.longitude]
            .map { $0.formatted(.number.precision(.fractionLength(4))) }.joined(separator: ", ")
        addPin(at: coordinate, title: "New pin", subtitle: subtitle)
    }

    private func addPin(at coordinate: CLLocationCoordinate2D, title: String, subtitle: String) {
        let pin = MKPointAnnotation()
        pin.coordinate = coordinate
        pin.title = title
        pin.subtitle = subtitle
        mapView.addAnnotation(pin)
    }
}

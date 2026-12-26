import MapKit

/// Makes satellite pictures with MapKit and keeps them, so scrolling back is instant.
@MainActor
final class SatelliteImages {
    static let shared = SatelliteImages()

    private let cache = NSCache<NSString, UIImage>()

    func image(of place: Place, size: CGSize) async throws -> UIImage {
        let key = "\(place.name) \(size.width)x\(size.height)" as NSString
        if let image = cache.object(forKey: key) { return image }

        let options = MKMapSnapshotter.Options()
        options.region = MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude),
            latitudinalMeters: place.span, longitudinalMeters: place.span
        )
        options.size = size
        options.preferredConfiguration = MKImageryMapConfiguration()
        let image = try await MKMapSnapshotter(options: options).start().image
        cache.setObject(image, forKey: key)
        return image
    }
}

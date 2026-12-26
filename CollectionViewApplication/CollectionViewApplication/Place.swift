import CoreLocation

struct Place: Hashable {
    let name: String
    let latitude: Double
    let longitude: Double
    /// The width of the picture on the ground, in meters.
    var span = 500.0

    static let istanbul = [
        Place(name: "Süleymaniye Mosque", latitude: 41.0162, longitude: 28.9640),
        Place(name: "Maiden's Tower", latitude: 41.0211, longitude: 29.0041, span: 250),
        Place(name: "Rumeli Fortress", latitude: 41.0848, longitude: 29.0563),
        Place(name: "Bosphorus Bridge", latitude: 41.0453, longitude: 29.0340, span: 2_500),
        Place(name: "Dolmabahçe Palace", latitude: 41.0392, longitude: 29.0005, span: 700),
        Place(name: "Hagia Sophia", latitude: 41.0086, longitude: 28.9802),
        Place(name: "Galata Tower", latitude: 41.0256, longitude: 28.9742, span: 250),
        Place(name: "Topkapı Palace", latitude: 41.0117, longitude: 28.9834, span: 800),
    ]
}

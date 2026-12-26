/// The model. It knows nothing about the screen.
struct Currency {
    var code: String
    var name: String
    var buying: Double
    var selling: Double

    /// Made-up prices in Turkish lira. `JsonApiApp` shows how to load real ones.
    static let example = Currency(code: "USD", name: "US dollar", buying: 42.95, selling: 43.05)
}

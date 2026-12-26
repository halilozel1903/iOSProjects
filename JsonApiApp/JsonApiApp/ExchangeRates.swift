import Foundation

/// The answer of https://frankfurter.dev, a free API that needs no key.
struct ExchangeRates: Decodable {
    let date: String
    let rates: [String: Double]

    static func latest(base: String) async throws -> ExchangeRates {
        let url = URL(string: "https://api.frankfurter.dev/v1/latest")!.appending(queryItems: [
            URLQueryItem(name: "base", value: base)
        ])
        let (data, response) = try await URLSession.shared.data(from: url)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw URLError(.badServerResponse) }
        return try JSONDecoder().decode(ExchangeRates.self, from: data)
    }
}

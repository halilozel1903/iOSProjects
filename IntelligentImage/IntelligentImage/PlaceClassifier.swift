import CoreML
import Vision

/// Runs the model away from the main thread, so the screen doesn't freeze.
enum PlaceClassifier {
    struct Place: Sendable {
        let name: String
        let confidence: Double
    }

    /// The three places that fit best.
    @concurrent
    static func classify(_ image: CGImage) async throws -> [Place] {
        let configuration = MLModelConfiguration()
        #if targetEnvironment(simulator)
        configuration.computeUnits = .cpuOnly
        #endif
        let model = try VNCoreMLModel(for: GoogLeNetPlaces(configuration: configuration).model)
        let request = VNCoreMLRequest(model: model)
        request.imageCropAndScaleOption = .centerCrop
        try VNImageRequestHandler(cgImage: image).perform([request])
        let results = request.results as? [VNClassificationObservation] ?? []
        return results.prefix(3).map {
            Place(name: $0.identifier.replacingOccurrences(of: "_", with: " "), confidence: Double($0.confidence))
        }
    }
}

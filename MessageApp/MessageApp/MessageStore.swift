import Foundation

/// The sent messages, saved in the user defaults. The app and Siri use the same store.
@MainActor
final class MessageStore {
    static let shared = MessageStore()

    var onChange: (() -> Void)?

    private(set) var messages: [String] {
        didSet {
            UserDefaults.standard.set(messages, forKey: "messages")
            onChange?()
        }
    }

    private init() {
        messages = UserDefaults.standard.stringArray(forKey: "messages") ?? []
    }

    func send(_ message: String) {
        messages.append(message)
    }
}

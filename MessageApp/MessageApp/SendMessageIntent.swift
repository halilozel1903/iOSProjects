import AppIntents

/// Siri, Spotlight and the Shortcuts app can run this without opening the app.
struct SendMessageIntent: AppIntent {
    static let title: LocalizedStringResource = "Send a message"
    static let description = IntentDescription("Adds a message to the list in MessageApp.")

    /// Siri asks for the text when it is missing.
    @Parameter(title: "Message", requestValueDialog: "What do you want to say?")
    var message: String

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        MessageStore.shared.send(message)
        return .result(dialog: "Sent: \(message)")
    }
}

/// Makes the phrase work right after the app is installed.
struct MessageShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: SendMessageIntent(),
            phrases: ["Send a message with \(.applicationName)"],
            shortTitle: "Send a message",
            systemImageName: "paperplane"
        )
    }
}

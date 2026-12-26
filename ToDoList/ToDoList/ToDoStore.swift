import Foundation

struct ToDoItem: Codable {
    var title: String
    var isDone = false
}

/// Keeps the items and saves them after every change.
@MainActor
final class ToDoStore {
    private let key = "items"

    private(set) var items: [ToDoItem] {
        didSet { UserDefaults.standard.set(try? JSONEncoder().encode(items), forKey: key) }
    }

    init() {
        let data = UserDefaults.standard.data(forKey: key)
        items = data.flatMap { try? JSONDecoder().decode([ToDoItem].self, from: $0) } ?? []
    }

    /// Returns false for an empty title.
    func add(_ title: String) -> Bool {
        let title = title.trimmingCharacters(in: .whitespaces)
        guard !title.isEmpty else { return false }
        items.append(ToDoItem(title: title))
        return true
    }

    func toggle(at index: Int) {
        items[index].isDone.toggle()
    }

    func remove(at index: Int) {
        items.remove(at: index)
    }

    func move(from source: Int, to destination: Int) {
        items.insert(items.remove(at: source), at: destination)
    }
}

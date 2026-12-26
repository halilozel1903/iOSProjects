import CoreData

/// Reads and writes the saved places. The model is in `MapView.xcdatamodeld`.
@MainActor
final class PlaceStore {
    private let container: NSPersistentContainer

    init() {
        container = NSPersistentContainer(name: "MapView")
        container.loadPersistentStores { _, error in
            if let error { fatalError("The database can't be opened: \(error)") }
        }
    }

    func all() throws -> [Place] {
        let request = Place.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "title", ascending: true)]
        return try container.viewContext.fetch(request)
    }

    func add(title: String, comment: String, latitude: Double, longitude: Double) throws {
        let place = Place(context: container.viewContext)
        place.title = title
        place.subtitle = comment
        place.latitude = latitude
        place.longitude = longitude
        try save()
    }

    func delete(_ place: Place) throws {
        container.viewContext.delete(place)
        try save()
    }

    private func save() throws {
        do {
            try container.viewContext.save()
        } catch {
            container.viewContext.rollback()
            throw error
        }
    }
}

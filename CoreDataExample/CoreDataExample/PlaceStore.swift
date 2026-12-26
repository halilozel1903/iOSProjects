import CoreData

/// Reads and writes the saved cities. The model is in `CoreDataExample.xcdatamodeld`.
@MainActor
final class PlaceStore {
    private let container: NSPersistentContainer

    init() {
        container = NSPersistentContainer(name: "CoreDataExample")
        container.loadPersistentStores { _, error in
            if let error { fatalError("The database can't be opened: \(error)") }
        }
    }

    func all() throws -> [City] {
        let request = City.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "name", ascending: true)]
        return try container.viewContext.fetch(request)
    }

    func add(name: String, country: String, image: Data?) throws {
        let city = City(context: container.viewContext)
        city.name = name
        city.country = country
        city.image = image
        try save()
    }

    func delete(_ city: City) throws {
        container.viewContext.delete(city)
        try save()
    }

    private func save() throws {
        do {
            try container.viewContext.save()
        } catch {
            // Without this the change would stay in memory and come back with the next save.
            container.viewContext.rollback()
            throw error
        }
    }
}

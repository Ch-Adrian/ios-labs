import SwiftUI
import SwiftData

@main
struct LibraryApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([Book.self])
        // isStoredInMemoryOnly: false -> data persists between launches
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}

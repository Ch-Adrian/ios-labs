import SwiftUI

@main
struct MessagesApp: App {
    @State private var store = MessageStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}

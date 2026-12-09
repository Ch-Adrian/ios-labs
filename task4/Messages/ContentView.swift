import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationSplitView {
            List {
                NavigationLink {
                    AddMessageView()
                } label: {
                    Label("New message", systemImage: "square.and.pencil")
                }
                NavigationLink {
                    LastMessageView()
                } label: {
                    Label("Last message", systemImage: "text.bubble")
                }
                NavigationLink {
                    MessageListView()
                } label: {
                    Label("All messages", systemImage: "list.bullet")
                }
            }
            .navigationTitle("Messages")
        } detail: {
            Text("Select a screen")
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ContentView()
        .environment(MessageStore())
}

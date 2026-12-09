import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("My library of books").font(.largeTitle).bold()
                Divider()
                NavigationLink {
                    AddBook().navigationTitle(Text("Add a book"))
                } label: {
                    HStack {
                        Image(systemName: "plus.circle")
                        Text("Add a book")
                    }
                }
                NavigationLink {
                    ListBooks().navigationTitle(Text("List of my books"))
                } label: {
                    HStack {
                        Image(systemName: "list.dash")
                        Text("List all books")
                    }
                }
                Spacer()
            }
            .font(.title3)
            .padding()
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Book.self, inMemory: true)
}

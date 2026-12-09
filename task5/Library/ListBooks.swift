import SwiftUI
import SwiftData

struct ListBooks: View {
    @Query(sort: \Book.title) private var items: [Book]

    var body: some View {
        VStack {
            if items.isEmpty {
                Spacer()
                Text("No books added yet.")
                    .foregroundStyle(.secondary)
                Spacer()
            } else {
                List(items, id: \.id) { book in
                    NavigationLink(destination: BookDetails(book: book)) {
                        VStack(alignment: .leading) {
                            Text(book.title).italic()
                            Text(book.author ?? "Unknown")
                            Text(book.publishingYear.map(String.init) ?? "Unknown year")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            NavigationLink {
                AddBook().navigationTitle(Text("Add a book"))
            } label: {
                HStack {
                    Image(systemName: "plus.circle")
                    Text("Add a book")
                }
            }
            .padding()
        }
    }
}

#Preview {
    NavigationStack { ListBooks() }
        .modelContainer(for: Book.self, inMemory: true)
}

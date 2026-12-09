import SwiftUI
import SwiftData

struct BookDetails: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    let book: Book
    @State private var showAlert = false
    @State private var showEditBook = false

    private func row(_ label: String, _ value: String?) -> some View {
        HStack(alignment: .top) {
            Text(label).bold()
            Spacer()
            Text(value ?? "Unknown").multilineTextAlignment(.trailing)
        }
    }

    var body: some View {
        VStack(spacing: 16) {
            Form {
                row("Title", book.title)
                row("Author(s)", book.author)
                row("Publication year", book.publishingYear.map(String.init))
                row("Place of publication", book.publishingAddress)
                row("Publisher", book.publisher)
                row("ISBN", book.isbn)
            }
            HStack(spacing: 24) {
                Button {
                    showEditBook = true
                } label: {
                    HStack {
                        Image(systemName: "square.and.pencil")
                        Text("Edit this book")
                    }
                }
                Button(role: .destructive) {
                    showAlert = true
                } label: {
                    HStack {
                        Image(systemName: "trash")
                        Text("Delete this book")
                    }
                }
            }
            .padding(.bottom)
        }
        .navigationTitle("Book details")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Are you sure you want to delete this book?", isPresented: $showAlert, actions: {
            Button("Yes", role: .destructive) {
                modelContext.delete(book)
                dismiss()
            }
            Button("No", role: .cancel) {
                showAlert = false
            }
        })
        .sheet(isPresented: $showEditBook) {
            NavigationStack {
                AddBook(book: book)
            }
        }
    }
}

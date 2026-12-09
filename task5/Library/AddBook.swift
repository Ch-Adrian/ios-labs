import SwiftUI
import SwiftData

/// Form used both for adding a new book and (when `book` is given) for editing one.
struct AddBook: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    private let book: Book?
    private var isEditMode: Bool { book != nil }

    @State private var title: String
    @State private var author: String
    @State private var publishingYear: String
    @State private var publisher: String
    @State private var publishingAddress: String
    @State private var isbn: String

    @State private var showAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""

    init(book: Book? = nil) {
        self.book = book
        _title = State(initialValue: book?.title ?? "")
        _author = State(initialValue: book?.author ?? "")
        _publishingYear = State(initialValue: {
            if let y = book?.publishingYear, y != 0 { return String(y) }
            return ""
        }())
        _publisher = State(initialValue: book?.publisher ?? "")
        _publishingAddress = State(initialValue: book?.publishingAddress ?? "")
        _isbn = State(initialValue: book?.isbn ?? "")
    }

    private func nilIfEmpty(_ s: String) -> String? {
        let t = s.trimmingCharacters(in: .whitespacesAndNewlines)
        return t.isEmpty ? nil : t
    }

    private func fail(_ title: String, _ message: String) {
        alertTitle = title
        alertMessage = message
        showAlert = true
    }

    private func save() {
        // Validation
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty else {
            fail("Missing title", "The title is required.")
            return
        }
        var year: Int? = nil
        let yearText = publishingYear.trimmingCharacters(in: .whitespaces)
        if !yearText.isEmpty {
            guard let y = Int(yearText), y > 0, y <= 9999 else {
                fail("Invalid year", "The publication year must be a positive whole number.")
                return
            }
            year = y
        }

        if let book {
            // Edit mode: update the existing object, then save
            book.title = cleanTitle
            book.author = nilIfEmpty(author)
            book.publishingYear = year
            book.publisher = nilIfEmpty(publisher)
            book.publishingAddress = nilIfEmpty(publishingAddress)
            book.isbn = nilIfEmpty(isbn)
            do {
                try modelContext.save()
                dismiss()
            } catch {
                fail("Save error", "The book cannot be saved.")
            }
        } else {
            // Add mode: insert a new object
            let newBook = Book(title: cleanTitle,
                               author: nilIfEmpty(author),
                               publishingYear: year,
                               publisher: nilIfEmpty(publisher),
                               publishingAddress: nilIfEmpty(publishingAddress),
                               isbn: nilIfEmpty(isbn))
            modelContext.insert(newBook)
            do {
                try modelContext.save()
                dismiss()
            } catch {
                fail("Save error", "The book cannot be saved.")
            }
        }
    }

    var body: some View {
        Form {
            Section(header: Text("Required data")) {
                TextField("Title", text: $title, prompt: Text("Title"))
                    .autocorrectionDisabled()
            }
            Section(header: Text("Other details")) {
                TextField("Author(s)", text: $author, prompt: Text("Author(s)"))
                    .autocorrectionDisabled()
                TextField("Publication year", text: $publishingYear, prompt: Text("Publication year"))
                    .autocorrectionDisabled()
                    .keyboardType(.numberPad)
                TextField("Publisher", text: $publisher, prompt: Text("Publisher"))
                    .autocorrectionDisabled()
                TextField("Place of publication", text: $publishingAddress, prompt: Text("Place of publication"))
                    .autocorrectionDisabled()
                TextField("ISBN", text: $isbn, prompt: Text("ISBN"))
                    .autocorrectionDisabled()
            }
            Section {
                Button("Save") { save() }
                    .buttonStyle(.borderedProminent)
            }
        }
        .navigationBarTitle(isEditMode ? "Edit book" : "Add book")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Cancel") { dismiss() }
            }
        }
        .alert(alertTitle, isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }
}

#Preview {
    NavigationStack { AddBook() }
        .modelContainer(for: Book.self, inMemory: true)
}

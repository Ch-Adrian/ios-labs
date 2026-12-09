import Foundation
import SwiftData

@Model
class Book {
    var id = UUID()
    var title: String
    var author: String?
    var publishingYear: Int?        // rok publikacji
    var publisher: String?
    var publishingAddress: String?  // miejsce publikacji
    var isbn: String?

    init(id: UUID = UUID(), title: String = "", author: String? = nil,
         publishingYear: Int? = nil, publisher: String? = nil,
         publishingAddress: String? = nil, isbn: String? = nil) {
        self.id = id
        self.title = title
        self.author = author
        self.publishingYear = publishingYear
        self.publisher = publisher
        self.publishingAddress = publishingAddress
        self.isbn = isbn
    }
}

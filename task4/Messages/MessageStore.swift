import Foundation
import Observation

/// Single source of truth shared by all screens.
@Observable
class MessageStore {
    var messages: [String] = []

    var lastMessage: String? { messages.last }

    func add(_ text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        messages.append(trimmed)
    }
}

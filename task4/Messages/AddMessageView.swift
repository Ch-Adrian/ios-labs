import SwiftUI

struct AddMessageView: View {
    @Environment(MessageStore.self) private var store
    @State private var text = ""
    @State private var saved = false

    var body: some View {
        VStack(spacing: 20) {
            Text("New message")
                .font(.largeTitle.bold())
            TextField("Type a message", text: $text)
                .textFieldStyle(.roundedBorder)
            Button {
                store.add(text)
                text = ""
                saved = true
            } label: {
                Label("Save", systemImage: "tray.and.arrow.down")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            if saved {
                Text("Saved! Messages: \(store.messages.count)")
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { AddMessageView() }
        .environment(MessageStore())
}

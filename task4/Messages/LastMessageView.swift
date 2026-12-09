import SwiftUI

struct LastMessageView: View {
    @Environment(MessageStore.self) private var store

    var body: some View {
        VStack(spacing: 20) {
            Text("Last message")
                .font(.largeTitle.bold())
            if let last = store.lastMessage {
                Text(last)
                    .font(.title2)
                    .multilineTextAlignment(.center)
            } else {
                Text("No messages yet. Add one on the \"New message\" screen.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            Spacer()
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { LastMessageView() }
        .environment(MessageStore())
}

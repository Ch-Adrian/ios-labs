import SwiftUI

struct MessageListView: View {
    @Environment(MessageStore.self) private var store

    var body: some View {
        VStack {
            Text("All messages")
                .font(.largeTitle.bold())
                .padding(.top)
            if store.messages.isEmpty {
                Spacer()
                Text("The list is empty. No messages have been entered yet.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
                Spacer()
            } else {
                List(Array(store.messages.enumerated()), id: \.offset) { index, message in
                    HStack {
                        Text("\(index + 1).").bold()
                        Text(message)
                    }
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { MessageListView() }
        .environment(MessageStore())
}

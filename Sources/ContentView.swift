import SwiftUI

struct ContentView: View {
    @State private var showChat = false

    var body: some View {
        VStack(spacing: 16) {
            Text("Genesys Web Messenger")
                .font(.headline)

            Button("Mulai Chat") {
                showChat = true
            }
            .buttonStyle(.borderedProminent)
        }
        .fullScreenCover(isPresented: $showChat) {
            GenesysChatContainer {
                showChat = false
            }
            .ignoresSafeArea()
        }
    }
}

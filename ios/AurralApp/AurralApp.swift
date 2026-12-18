import SwiftUI

@main
struct AurralApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}

struct RootView: View {
    @State private var serverURL: URL? = ServerSettings.shared.serverURL

    var body: some View {
        Group {
            if let serverURL {
                WebScreen(serverURL: serverURL) {
                    ServerSettings.shared.serverURL = nil
                    self.serverURL = nil
                }
            } else {
                ConnectView { url in
                    ServerSettings.shared.serverURL = url
                    serverURL = url
                }
            }
        }
        .preferredColorScheme(.dark)
        .background(Color.black)
    }
}

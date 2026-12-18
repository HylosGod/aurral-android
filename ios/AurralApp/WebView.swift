import SwiftUI
import WebKit

struct WebScreen: View {
    let serverURL: URL
    let onDisconnect: () -> Void

    var body: some View {
        WebView(url: serverURL)
            .ignoresSafeArea()
            .background(Color.black)
    }
}

/// The app surface: the server's own UI, no browser chrome.
struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.backgroundColor = .black
        webView.allowsBackForwardNavigationGestures = true
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}
}

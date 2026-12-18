import Foundation

/// Same address rules as the Android app: one field, scheme and port inferred,
/// then a health check before the UI opens.
enum ServerAddress {
    static func normalize(_ raw: String) -> URL? {
        var text = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        while text.hasSuffix("/") { text.removeLast() }
        guard !text.isEmpty else { return nil }

        let hasScheme = text.hasPrefix("http://") || text.hasPrefix("https://")
        let local = ["100.", "192.168.", "10.", "172.", "127.", "localhost"]
            .contains { text.hasPrefix($0) }
        if !hasScheme { text = (local ? "http://" : "https://") + text }

        guard var components = URLComponents(string: text),
              let host = components.host, !host.isEmpty else { return nil }
        if components.port == nil && components.scheme == "http" { components.port = 3001 }
        components.path = components.path.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        return components.url
    }

    static func probe(_ base: URL, completion: @escaping (Result<URL, Error>) -> Void) {
        let health = base.appendingPathComponent("api/health/bootstrap")
        var request = URLRequest(url: health)
        request.timeoutInterval = 8
        URLSession.shared.dataTask(with: request) { _, response, error in
            if let error {
                completion(.failure(error))
                return
            }
            guard let http = response as? HTTPURLResponse,
                  (200...399).contains(http.statusCode) else {
                completion(.failure(NSError(
                    domain: "Aurral",
                    code: 1,
                    userInfo: [NSLocalizedDescriptionKey: "The server did not answer"])))
                return
            }
            completion(.success(base))
        }.resume()
    }
}

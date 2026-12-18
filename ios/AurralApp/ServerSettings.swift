import Foundation

/// The one thing the app remembers: which server it points at.
final class ServerSettings {
    static let shared = ServerSettings()
    private let defaults = UserDefaults.standard
    private let urlKey = "server_url"
    private let tailnetKeyKey = "tailnet_auth_key"

    var serverURL: URL? {
        get { defaults.string(forKey: urlKey).flatMap(URL.init(string:)) }
        set { defaults.set(newValue?.absoluteString, forKey: urlKey) }
    }

    /// Used by the tailnet join once the Network Extension path exists.
    var tailnetAuthKey: String? {
        get { defaults.string(forKey: tailnetKeyKey) }
        set { defaults.set(newValue, forKey: tailnetKeyKey) }
    }
}

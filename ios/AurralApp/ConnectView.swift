import SwiftUI

struct ConnectView: View {
    var onConnected: (URL) -> Void

    @State private var address = ""
    @State private var tailnetKey = ""
    @State private var busy = false
    @State private var error: String?

    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Text("Aurral").font(.largeTitle.bold())
            Text("Connect to your server").foregroundStyle(.secondary)

            TextField("Server address", text: $address)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.URL)
                .textFieldStyle(.roundedBorder)

            SecureField("Tailnet auth key (optional)", text: $tailnetKey)
                .textFieldStyle(.roundedBorder)

            Text("Only needed to reach a tailnet address without the Tailscale app.")
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)

            if let error {
                Text(error).foregroundStyle(.red).font(.footnote)
            }

            Button {
                connect()
            } label: {
                Group {
                    if busy { ProgressView() } else { Text("Connect").frame(maxWidth: .infinity) }
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(busy || address.isEmpty)

            Text("Unofficial Aurral client · github.com/HylosGod/aurral")
                .font(.caption2)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding(24)
    }

    private func connect() {
        guard let url = ServerAddress.normalize(address) else {
            error = "Enter the server address"
            return
        }
        busy = true
        error = nil
        ServerSettings.shared.tailnetAuthKey = tailnetKey.isEmpty ? nil : tailnetKey
        ServerAddress.probe(url) { result in
            DispatchQueue.main.async {
                busy = false
                switch result {
                case .success(let reachable): onConnected(reachable)
                case .failure(let failure): error = failure.localizedDescription
                }
            }
        }
    }
}

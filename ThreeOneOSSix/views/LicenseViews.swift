import SwiftUI

// Simulate failed submissions without accepting a key.
struct LicenseActivationView: View {
    @Environment(\.appLanguage) private var language
    @State private var showSettings = false
    @State private var attempts = ActivationHelpAttempts()

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                HStack {
                    Spacer()
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "globe")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(AppTheme.accent)
                            .frame(width: 38, height: 38)
                            .background(AppTheme.accent.opacity(0.12), in: Circle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(language.text("settings.language"))
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)

                GeometryReader { geometry in
                    ScrollView {
                        VStack(spacing: 0) {
                            Spacer(minLength: 24)

                            VStack(spacing: 14) {
                                AppLogo(size: 84)
                                    .accessibilityHidden(true)
                                Text("AIM CORE")
                                    .font(.system(size: 34, weight: .heavy))
                                    .tracking(1.0)
                                    .foregroundStyle(.white)
                                Text(language.text("preview.secured"))
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundStyle(.white.opacity(0.72))
                            }

                            VStack(alignment: .leading, spacing: 14) {
                                Text(language.text("license.key_title"))
                                    .font(.system(size: 11, weight: .semibold))
                                    .tracking(1.4)
                                    .foregroundStyle(AppTheme.tertiaryText)

                                HStack(spacing: 10) {
                                    Image(systemName: "key.fill")
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundStyle(AppTheme.tertiaryText)
                                        .accessibilityHidden(true)

                                    Text(language.text("license.key_placeholder"))
                                        .font(.system(size: 16, weight: .medium, design: .rounded))
                                        .foregroundStyle(AppTheme.secondaryText)
                                    Spacer(minLength: 0)
                                }
                                .padding(.horizontal, 18)
                                .frame(height: 56)
                                .background(Color.white.opacity(0.06), in: Capsule())
                                .overlay(Capsule().stroke(AppTheme.accent.opacity(0.22), lineWidth: 1))

                                Button {
                                    attempts.rejected()
                                } label: {
                                    Label(language.text("support.simulate"), systemImage: "key.fill")
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundStyle(.black)
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 56)
                                        .background(Color.white.opacity(0.85), in: Capsule())
                                }
                                .buttonStyle(.plain)
                                .padding(.top, 10)
                                ActivationSupportHint(count: attempts.count)
                                Text(language.text("preview.offline"))
                                    .multilineTextAlignment(.center)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundStyle(.white.opacity(0.62))
                                    .frame(maxWidth: .infinity, alignment: .center)
                                    .padding(.top, 4)
                            }
                            .padding(.top, 24)

                            Spacer(minLength: 36)
                        }
                        .padding(.horizontal, 28)
                        .frame(maxWidth: 420)
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: geometry.size.height)
                    }
                    .scrollDismissesKeyboard(.interactively)
                }
            }
        }
        .tint(AppTheme.accent)
        .sheet(isPresented: $showSettings) {
            SettingsView(licenseScreen: true)
        }
    }
}

// This count lasts for the current activation session only.
struct ActivationHelpAttempts {
    private(set) var count = 0

    mutating func rejected() {
        count = (count == 1) ? 2 : 1
    }

    mutating func reset() {
        count = 0
    }
}

// No form values, license data or device identifiers are used to build either link.
private enum ActivationSupportLink {
    static let username = "SIFU_IOS"
    static let draft = "Hello brother, I’m having trouble setting up the AIM CORE panel. Could you please help me?"

    static func url(native: Bool) -> URL? {
        var target = URLComponents()
        target.scheme = native ? "tg" : "https"
        target.host = native ? "resolve" : "t.me"
        target.path = native ? "" : "/" + username
        var items: [URLQueryItem] = []
        if native { items.append(URLQueryItem(name: "domain", value: username)) }
        items.append(URLQueryItem(name: "text", value: draft))
        target.queryItems = items
        return target.url
    }
}

private struct InvalidKeyRedirectResponse: Decodable {
    let enabled: Bool
    let attemptLimit: Int
    let redirectUrl: String
    let message: String
}

private enum InvalidKeyRedirectAPI {
    static let endpoint = URL(string:
        "https://dashboard.160-236-59-174.sslip.io/api/v1/robo/invalid-key-redirect"
    )!

    static func configuration() async -> InvalidKeyRedirectResponse? {
        var request = URLRequest(url: endpoint)
        request.httpMethod = "GET"
        request.timeoutInterval = 12
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("no-cache", forHTTPHeaderField: "Cache-Control")

        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse,
                  http.statusCode == 200,
                  data.count <= 8_192 else { return nil }
            let config = try JSONDecoder().decode(InvalidKeyRedirectResponse.self, from: data)
            guard config.attemptLimit > 0,
                  let url = URL(string: config.redirectUrl),
                  url.scheme?.lowercased() == "https",
                  ["t.me", "telegram.me"].contains(url.host?.lowercased() ?? "") else {
                return nil
            }
            return config
        } catch {
            return nil
        }
    }

    static func destination(from config: InvalidKeyRedirectResponse) -> URL? {
        guard var components = URLComponents(string: config.redirectUrl),
              components.scheme?.lowercased() == "https",
              ["t.me", "telegram.me"].contains(components.host?.lowercased() ?? "") else {
            return nil
        }
        if !config.message.isEmpty {
            var items = components.queryItems ?? []
            if !items.contains(where: { $0.name == "text" }) {
                items.append(URLQueryItem(name: "text", value: config.message))
            }
            components.queryItems = items
        }
        return components.url
    }
}

private struct ActivationSupportHint: View {
    @Environment(\.appLanguage) private var language
    @Environment(\.openURL) private var openURL
    let count: Int
    @State private var isChecking = false

    var body: some View {
        VStack(spacing: 8) {
            if count == 1 {
                Text(language.text("support.next_attempt"))
                    .font(.footnote)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(AppTheme.secondaryText)
            } else if count >= 2 {
                if isChecking {
                    ProgressView().tint(AppTheme.accent)
                } else {
                    Text("Checking activation support settings…")
                        .font(.footnote)
                        .foregroundStyle(AppTheme.secondaryText)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .task(id: count) {
            guard count >= 2, !isChecking else { return }
            isChecking = true
            let config = await InvalidKeyRedirectAPI.configuration()
            await MainActor.run {
                isChecking = false
                guard let config,
                      config.enabled,
                      count >= config.attemptLimit,
                      let destination = InvalidKeyRedirectAPI.destination(from: config) else {
                    return
                }
                openURL(destination)
            }
        }
    }
}

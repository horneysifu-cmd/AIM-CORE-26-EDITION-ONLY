import SwiftUI
import UIKit
import Combine

@main
struct AimCoreApp: App {
    @AppStorage(AppLanguage.storageKey) private var code = AppLanguage.english.rawValue
    @AppStorage(AppTheme.streamerModeStorageKey) private var hideOnCapture = false
    @State private var isCaptured = UIScreen.main.isCaptured

    private var language: AppLanguage { AppLanguage(rawValue: code) ?? .english }

    var body: some Scene {
        WindowGroup {
            ZStack {
                ContentView()
                if hideOnCapture && isCaptured {
                    StreamerPrivacyOverlay()
                }
            }
            .onReceive(NotificationCenter.default.publisher(for: UIScreen.capturedDidChangeNotification)) { _ in
                isCaptured = UIScreen.main.isCaptured
            }
            .environment(\.appLanguage, language)
            .environment(\.locale, language.locale)
            .environment(\.layoutDirection, language == .arabic ? .rightToLeft : .leftToRight)
            .preferredColorScheme(.dark)
        }
    }
}

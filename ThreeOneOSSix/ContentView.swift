import SwiftUI
import UIKit

struct ContentView: View {
    @Environment(\.appLanguage) private var language
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var tab: VitaTab = .home

    private var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "—"
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            if !reduceMotion {
                VitaBannerVideo(isPlaying: true, resourceName: "background")
                    .ignoresSafeArea()
                    .scaleEffect(1.04)
                Color.black.opacity(0.32).ignoresSafeArea()
            }
            switch tab {
            case .home:
                LicenseActivationView()
            case .info:
                ScrollView {
                    profilePage
                        .frame(maxWidth: 560)
                        .padding(.horizontal, AppTheme.pagePadding)
                        .padding(.top, 16)
                        .padding(.bottom, 20)
                        .frame(maxWidth: .infinity)
                }
                .scrollIndicators(.hidden)
            case .settings:
                SettingsView(embedded: true)
            }
        }
        .safeAreaInset(edge: .bottom) {
            VitaLiquidTabBar(selection: $tab)
                .padding(.horizontal, 14)
                .padding(.vertical, 6)
        }
        .tint(AppTheme.accent)
    }

    private var profilePage: some View {
        VStack(alignment: .leading, spacing: 22) {
            HStack(spacing: 14) {
                AppLogo(size: 52)
                VStack(alignment: .leading, spacing: 3) {
                    Text("AIM CORE")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(AppTheme.primaryText)
                    Text(language.text("common.play_beyond_limits"))
                        .font(.system(size: 13))
                        .foregroundStyle(AppTheme.secondaryText)
                }
                Spacer(minLength: 0)
                Button {
                    tab = .settings
                } label: {
                    Image(systemName: "gearshape.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(AppTheme.accent)
                        .frame(width: 34, height: 34)
                        .background(AppTheme.accent.opacity(0.12), in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(language.text("common.settings"))
            }

            profileSection(language.text("common.device")) {
                VitaProfileRow(
                    icon: "iphone",
                    title: language.text("common.model"),
                    value: UIDevice.current.model
                )
                VitaProfileRow(
                    icon: "cpu",
                    title: language.text("settings.ios_version"),
                    value: UIDevice.current.systemVersion
                )
            }

            profileSection(language.text("common.app")) {
                VitaProfileRow(
                    icon: "info.circle.fill",
                    title: language.text("common.name"),
                    value: "AIM CORE"
                )
                VitaProfileRow(
                    icon: "square.stack.3d.up.fill",
                    title: language.text("common.version"),
                    value: appVersion
                )
            }

            profileSection(language.text("profile.developer")) {
                VitaProfileRow(
                    icon: "person.fill",
                    title: language.text("profile.developer_name"),
                    value: "@SIFU_IOS"
                )
            }

            previewNotes
        }
    }

    private var previewNotes: some View {
        VStack(alignment: .leading, spacing: 8) {
            VitaSectionHeader(title: language.text("notes.sample"))
            VitaProfileCard {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        VitaProfileIcon(systemName: "doc.fill")
                        Text(language.text("license.whats_new"))
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(AppTheme.primaryText)
                        Spacer(minLength: 8)
                        Text("v\(appVersion)")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(AppTheme.secondaryText)
                    }
                    Rectangle()
                        .fill(AppTheme.hairline)
                        .frame(height: 0.5)
                    ForEach(["notes.logo", "notes.notice"], id: \.self) { key in
                        HStack(alignment: .firstTextBaseline, spacing: 10) {
                            Text("•").accessibilityHidden(true)
                            Text(language.text(key)).fixedSize(horizontal: false, vertical: true)
                        }
                        .font(.system(size: 14))
                        .foregroundStyle(AppTheme.secondaryText)
                    }
                }
                .padding(16)
            }
        }
    }

    private func profileSection<Content: View>(
        _ title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            VitaSectionHeader(title: title)
            VitaProfileCard(content: content)
        }
    }
}

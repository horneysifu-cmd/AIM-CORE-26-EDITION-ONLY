import AVFoundation
import SwiftUI
import UIKit

// MARK: - AIM CORE Design System
// Shared styles for the offline presentation.

enum AppTheme {
    static let streamerModeStorageKey = "aimcore.streamerMode"
    static var accent: Color {
        Color(red: 0.9490196, green: 0.9490196, blue: 0.9490196)
    }

    static var isLightMode: Bool {
        false
    }

    // Shared theme values kept for all existing views/components.
    static var accentDeep: Color { Color(red: 0.12, green: 0.12, blue: 0.13) }
    static var accentGradient: LinearGradient {
        LinearGradient(
            colors: [Color(red: 0.16, green: 0.16, blue: 0.17), Color.black],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    static var pageBackground: Color { Color.black }
    static var consoleBackground: Color { Color.white.opacity(0.045) }
    static var card: Color { Color.white.opacity(0.08) }
    static var cardSelected: Color { Color.white }
    static var primaryText: Color { Color.white }
    static var secondaryText: Color { Color.white.opacity(0.68) }
    static var tertiaryText: Color { Color.white.opacity(0.45) }
    static var hairline: Color { Color.white.opacity(0.12) }
    static var controlFill: Color { Color.white.opacity(0.08) }
    static var glassFill: Color { Color.white.opacity(0.06) }
    static var glassBorder: Color { Color.white.opacity(0.14) }
    static var glassCardFill: Color { Color.white.opacity(0.08) }

    static let pagePadding: CGFloat = 20
    static let sectionSpacing: CGFloat = 24
    static let rowPadding: CGFloat = 16
    static let pageInset: CGFloat = 20
    static let rowIconSize: CGFloat = 17
    static let rowIconFrame: CGFloat = 28
    static let fileRowIconSize: CGFloat = 17
    static let fileRowIconFrame: CGFloat = 30
    static let fileRowHeight: CGFloat = 60
    static let appIconSize: CGFloat = 32
    static let emptyIconSize: CGFloat = 30
    static let selectionIconSize: CGFloat = 18
    static let contentCardCornerRadius: CGFloat = 18
    static let contentCardInset: CGFloat = 16
    static let contentCardPadding: CGFloat = 16
}

// MARK: - App Logo
struct AppLogo: View {
    var size: CGFloat = 44
    var body: some View {
        Group {
            if let img = UIImage(named: "AppLogo") {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "bolt.fill")
                    .font(.system(size: size * 0.5, weight: .bold))
                    .foregroundStyle(AppTheme.primaryText)
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: size * 0.22, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: size * 0.22, style: .continuous)
                .strokeBorder(AppTheme.glassBorder, lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.12), radius: 6, x: 0, y: 3)
    }
}

// MARK: - Vita Profile Icon
struct VitaProfileIcon: View {
    let systemName: String
    var tint: Color = AppTheme.accent

    var body: some View {
        ZStack {
            Circle()
                .fill(tint.opacity(0.08))
                .overlay(Circle().strokeBorder(tint.opacity(0.18), lineWidth: 0.5))
            Image(systemName: systemName)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(tint)
        }
        .frame(width: 36, height: 36)
        .accessibilityHidden(true)
    }
}

// MARK: - Profile row
struct VitaProfileRow: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    var value: String? = nil
    var badge: String? = nil
    var badgeColor: Color = Color(red: 0.22, green: 0.86, blue: 0.48)

    var body: some View {
        HStack(spacing: 12) {
            VitaProfileIcon(systemName: icon)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(AppTheme.primaryText)
                if let subtitle, !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundStyle(AppTheme.secondaryText)
                }
            }
            Spacer(minLength: 8)
            if let badge {
                Text(badge)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(badgeColor)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 5)
                    .background(badgeColor.opacity(0.14), in: Capsule())
            } else if let value {
                Text(value)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(AppTheme.secondaryText)
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 11)
        .frame(minHeight: 56)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Profile card (glass)
struct VitaProfileCard<Content: View>: View {
    let content: Content
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    var body: some View {
        VStack(spacing: 0) {
            content
        }
        .background(AppTheme.glassCardFill, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(AppTheme.glassBorder, lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 3)
    }
}

// MARK: - Section header
struct VitaSectionHeader: View {
    let title: String
    var body: some View {
        Text(title.uppercased())
            .font(.system(size: 11, weight: .semibold))
            .tracking(0.8)
            .foregroundStyle(AppTheme.secondaryText)
            .padding(.horizontal, 4)
    }
}

// MARK: - Liquid tab bar
struct VitaLiquidTabBar: View {
    @Binding var selection: VitaTab
    @Environment(\.appLanguage) private var language
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Namespace private var selectedTab

    var body: some View {
        HStack(spacing: 0) {
            ForEach(VitaTab.allCases, id: \.self) { tab in
                tabButton(tab)
            }
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 6)
        .frame(height: 62)
        .frame(maxWidth: 360)
        .background { glassCapsule }
        .clipShape(Capsule())
        .shadow(color: .black.opacity(0.12), radius: 20, y: 8)
        .frame(maxWidth: .infinity)
    }

    private var glassCapsule: some View {
        Capsule()
            .fill(AppTheme.glassCardFill)
            .overlay {
                Capsule()
                    .strokeBorder(AppTheme.glassBorder, lineWidth: 1)
            }
    }

    private func tabButton(_ tab: VitaTab) -> some View {
        let selected = selection == tab
        return Button {
            guard selection != tab else { return }
            withAnimation(
                reduceMotion
                    ? .easeOut(duration: 0.15)
                    : .spring(response: 0.36, dampingFraction: 0.86)
            ) {
                selection = tab
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: selected ? tab.selectedIcon : tab.icon)
                    .font(.system(size: 14, weight: .semibold))
                    .symbolRenderingMode(.monochrome)
                    .frame(width: 18, height: 18)
                Text(language.text(tabTitleKey(tab)))
                    .font(.system(size: 12, weight: .bold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .foregroundStyle(selected ? Color.black : Color.white)
            .padding(.horizontal, 6)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                if selected {
                    Capsule()
                        .fill(Color.white)
                        .matchedGeometryEffect(id: "selected-tab", in: selectedTab)
                }
            }
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
        .accessibilityLabel(language.text(tabTitleKey(tab)))
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    private func tabTitleKey(_ tab: VitaTab) -> String {
        switch tab {
        case .home: return "license.activate"
        case .info: return "tab.account"
        case .settings: return "common.settings"
        }
    }
}

// MARK: - Persistent background video
struct VitaBannerVideo: UIViewRepresentable, Equatable {
    @Environment(\.scenePhase) private var scenePhase
    var isPlaying: Bool
    var resourceName: String = "background"

    static func == (lhs: VitaBannerVideo, rhs: VitaBannerVideo) -> Bool {
        lhs.isPlaying == rhs.isPlaying && lhs.resourceName == rhs.resourceName
    }

    func makeUIView(context: Context) -> VitaBannerPlayerView {
        let view = VitaBannerPlayerView(resourceName: resourceName)
        view.load()
        view.setPlaying(isPlaying && scenePhase == .active)
        return view
    }

    func updateUIView(_ uiView: VitaBannerPlayerView, context: Context) {
        uiView.setPlaying(isPlaying && scenePhase == .active)
    }
}

final class VitaBannerPlayerView: UIView {
    override static var layerClass: AnyClass { AVPlayerLayer.self }

    private let resourceName: String
    private var playerLayerView: AVPlayerLayer { layer as! AVPlayerLayer }
    private var looper: AVPlayerLooper?
    private var player: AVQueuePlayer?

    init(resourceName: String) {
        self.resourceName = resourceName
        super.init(frame: .zero)
    }

    required init?(coder: NSCoder) {
        self.resourceName = "background"
        super.init(coder: coder)
    }

    func load() {
        guard player == nil,
              let url = Bundle.main.url(forResource: resourceName, withExtension: "mp4")
                ?? Bundle.main.url(forResource: resourceName, withExtension: "mov") else {
            backgroundColor = .black
            return
        }

        let item = AVPlayerItem(url: url)
        item.preferredForwardBufferDuration = 1
        let queue = AVQueuePlayer(items: [])
        queue.automaticallyWaitsToMinimizeStalling = false
        queue.actionAtItemEnd = .none
        queue.isMuted = true
        looper = AVPlayerLooper(player: queue, templateItem: item)
        player = queue
        playerLayerView.player = queue
        playerLayerView.videoGravity = .resizeAspectFill
        backgroundColor = .black
    }

    func setPlaying(_ playing: Bool) {
        if playing {
            if player == nil { load() }
            playerLayerView.player = player
            player?.isMuted = true
            player?.play()
        } else {
            player?.pause()
        }
    }

    deinit {
        player?.pause()
        playerLayerView.player = nil
        looper = nil
        player = nil
    }
}

struct StreamerPrivacyOverlay: View {
    @Environment(\.appLanguage) private var language

    var body: some View {
        ZStack {
            AppTheme.pageBackground.ignoresSafeArea()
            VStack(spacing: 16) {
                AppLogo(size: 60)
                Text("AIM CORE")
                    .font(.system(size: 27, weight: .bold))
                    .foregroundStyle(AppTheme.primaryText)
                Text(language.text("license.streamer_mode"))
                    .font(.system(size: 12, weight: .bold))
                    .tracking(1.2)
                    .foregroundStyle(AppTheme.secondaryText)
            }
            .padding(28)
            .frame(maxWidth: 430)
        }
        .accessibilityHidden(true)
    }
}

// MARK: - VitaTab
enum VitaTab: Int, CaseIterable, Hashable {
    case home
    case info
    case settings

    var icon: String {
        switch self {
        case .home: return "key.fill"
        case .info: return "person.crop.circle"
        case .settings: return "gearshape"
        }
    }

    var selectedIcon: String {
        switch self {
        case .home: return "key.fill"
        case .info: return "person.crop.circle.fill"
        case .settings: return "gearshape.fill"
        }
    }
}

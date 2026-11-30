import SwiftUI

struct ContentView: View {
    @AppStorage("qiyas_appearance_mode") private var appearanceRaw: String = StudyAppearanceMode.calmLight.rawValue
    @State private var selectedTab: Int = 0
    @State private var showIntroSplash: Bool = true

    private var currentAppearance: StudyAppearanceMode {
        StudyAppearanceMode(rawValue: appearanceRaw) ?? .calmLight
    }

    var body: some View {
        ZStack {
            TabView(selection: $selectedTab) {
                HomeDashboardView(selectedTab: $selectedTab)
                    .tabItem {
                        Label("الرئيسية", systemImage: "house.fill")
                    }
                    .tag(0)

                TrackHubView(track: .qudurat)
                    .tabItem {
                        Label("القدرات", systemImage: "brain.head.profile")
                    }
                    .tag(1)

                TrackHubView(track: .tahsili)
                    .tabItem {
                        Label("التحصيلي", systemImage: "atom")
                    }
                    .tag(2)

                AnalyticsProgressView()
                    .tabItem {
                        Label("إحصائياتي", systemImage: "chart.bar.fill")
                    }
                    .tag(3)
            }
            .tint(selectedTab == 2 ? QiyasTheme.tahsiliBlue : QiyasTheme.quduratGreen)

            if showIntroSplash {
                IntroSignatureSplashView {
                    withAnimation(.easeOut(duration: 0.35)) {
                        showIntroSplash = false
                    }
                }
                .transition(.opacity)
                .zIndex(10)
            }
        }
        .preferredColorScheme(currentAppearance.colorScheme)
        .environment(\.layoutDirection, .rightToLeft)
        .task {
            try? await Task.sleep(nanoseconds: 2_800_000_000)
            if showIntroSplash {
                withAnimation(.easeOut(duration: 0.45)) {
                    showIntroSplash = false
                }
            }
        }
    }
}

private struct IntroSignatureSplashView: View {
    let onContinue: () -> Void
    @State private var gentleFloat: Bool = false

    var body: some View {
        ZStack {
            CalmAmbientBackground(accent: QiyasTheme.quduratGreen)

            // Subtle calm academic rings
            GeometryReader { geo in
                Circle()
                    .stroke(QiyasTheme.quduratGreen.opacity(0.12), lineWidth: 1.5)
                    .frame(width: 280, height: 280)
                    .position(x: geo.size.width * 0.85, y: geo.size.height * 0.16)
                    .scaleEffect(gentleFloat ? 1.04 : 0.98)

                Circle()
                    .stroke(QiyasTheme.tahsiliBlue.opacity(0.11), lineWidth: 1.5)
                    .frame(width: 240, height: 240)
                    .position(x: geo.size.width * 0.15, y: geo.size.height * 0.82)
                    .scaleEffect(gentleFloat ? 0.97 : 1.03)
            }
            .allowsHitTesting(false)

            VStack(spacing: 22) {
                Spacer()

                BrandBadgeLogo(size: 94)
                    .shadow(color: QiyasTheme.quduratGreen.opacity(0.24), radius: 20, y: 8)
                    .scaleEffect(gentleFloat ? 1.02 : 0.99)

                VStack(spacing: 8) {
                    Text("منصة قياس برو")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text("رفيقك الهادئ للتفوق في القدرات العامة والتحصيلي")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(QiyasTheme.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                }

                VStack(spacing: 10) {
                    Image(systemName: "sparkles")
                        .font(.title2)
                        .foregroundStyle(QiyasTheme.gold)
                    Text("نتمنى لكم التوفيق والنجاح")
                        .font(.title3.bold())
                        .foregroundStyle(QiyasTheme.textPrimary)
                    Text("مع تحيات الطالبات أسيل و هتون بن سعود")
                        .font(.subheadline.bold())
                        .foregroundStyle(QiyasTheme.gold)
                }
                .multilineTextAlignment(.center)
                .padding(.horizontal, 26)
                .padding(.vertical, 20)
                .frame(maxWidth: 420)
                .calmCard(accent: QiyasTheme.gold, cornerRadius: 24)
                .padding(.horizontal, 24)

                Spacer()

                Button(action: onContinue) {
                    HStack(spacing: 8) {
                        Text("ابدأ التدريب")
                        Image(systemName: "arrow.left")
                    }
                    .font(.headline.bold())
                    .padding(.horizontal, 38)
                    .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
                .tint(QiyasTheme.quduratGreen)
                .padding(.bottom, 42)
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 2.4).repeatForever(autoreverses: true)) {
                gentleFloat = true
            }
        }
    }
}

import SwiftUI

struct SplashView: View {
    @State private var progress: CGFloat = 0
    let onComplete: () -> Void

    var body: some View {
        GeometryReader { proxy in
            let isLandscape = proxy.size.width > proxy.size.height

            let isCompact = proxy.size.height < 700

            ZStack {
                Image(isLandscape ? "bg_loading_horizontal" : "bg_loading")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    Spacer()

                    mainContentView
                        .frame(maxWidth: isLandscape ? proxy.size.width * 0.8 : proxy.size.width * 0.85)
                        .frame(maxHeight: isLandscape ? proxy.size.height * 0.6 : proxy.size.height * (isCompact ? 0.45 : 0.6))

                    Spacer()

                    loadingBarView
                        .padding(.bottom, isLandscape ? 20 : (isCompact ? 24 : 50))
                }
                .padding(.horizontal, isLandscape ? 40 : DesignSystem.Spacing.screenHorizontal)
            }
        }
        .task {
            withAnimation(.easeInOut(duration: 1.0)) {
                progress = 1.0
            }
            // Transition logic is handled by the root view when data is loaded
        }
        .ignoresSafeArea()
    }

    private var mainContentView: some View {
        GeometryReader { p in
            let isLandscape = p.size.width > p.size.height
            Image(isLandscape ? "icon_horizontal" : "icon_vertical")
                .resizable()
                .scaledToFit()
        }
    }

    private var loadingBarView: some View {
        VStack(spacing: 12) {
            Text("Loading...")
                .font(DesignSystem.Fonts.splashLoading())
                .foregroundColor(DesignSystem.Colors.iconOnAccent)

            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 70)
                    .fill(Color.white)
                    .frame(height: 18)

                RoundedRectangle(cornerRadius: 70)
                    .fill(DesignSystem.Colors.blueAccent)
                    .frame(height: 16)
                    .padding(.horizontal, 1)

                GeometryReader { geo in
                    RoundedRectangle(cornerRadius: 70)
                        .fill(DesignSystem.Colors.yellowAccent)
                        .frame(width: max(0, (geo.size.width - 2) * progress), height: 16)
                        .padding(.leading, 1)
                }
                .frame(height: 16)
            }
            .frame(maxWidth: 302)
            .frame(height: 18)
        }
    }
}

#Preview {
    SplashView(onComplete: {})
}

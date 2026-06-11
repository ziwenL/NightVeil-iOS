import SwiftUI

struct HomeView: View {
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.09, green: 0.10, blue: 0.16),
                    Color(red: 0.17, green: 0.19, blue: 0.28)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    statusCard
                    presetsCard
                    capabilityCard
                }
                .padding(20)
            }

            if viewModel.state.overlayState == .running {
                Color.black
                    .opacity(viewModel.opacity / 100.0)
                    .ignoresSafeArea()
                    .allowsHitTesting(false)
                    .transition(.opacity)
            }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            viewModel.onAppear()
        }
        .onChange(of: scenePhase) { _, newPhase in
            viewModel.handleScenePhase(newPhase)
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.state.overlayState)
        .animation(.easeInOut(duration: 0.2), value: viewModel.opacity)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(NSLocalizedString("home_title", comment: "Home title"))
                .font(.system(size: 30, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text(NSLocalizedString("home_subtitle", comment: "Home subtitle"))
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.75))
        }
    }

    private var statusCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(statusText)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(viewModel.state.overlayState == .running ? Color.green : Color.white.opacity(0.7))

            Text(viewModel.opacityValueText)
                .font(.system(size: 44, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text(NSLocalizedString("opacity_label", comment: "Opacity label"))
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.75))

            Slider(
                value: Binding(
                    get: { viewModel.opacity },
                    set: { viewModel.updateOpacity(to: Int($0.rounded())) }
                ),
                in: Double(MaskOpacity.minimum)...Double(MaskOpacity.maximum),
                step: Double(MaskOpacity.step)
            )
            .tint(Color(red: 0.86, green: 0.72, blue: 0.38))

            Text(viewModel.lastUsedText)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.7))

            Button(action: viewModel.primaryButtonTapped) {
                Text(viewModel.primaryButtonTitle)
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .buttonStyle(.borderedProminent)
            .tint(viewModel.state.primaryAction == .stop ? Color(red: 0.20, green: 0.58, blue: 0.29) : Color(red: 0.84, green: 0.69, blue: 0.33))
            .disabled(viewModel.state.primaryAction == .unavailable)
        }
        .padding(20)
        .background(Color.white.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
    }

    private var presetsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Presets")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            HStack(spacing: 10) {
                ForEach(MaskOpacity.presets, id: \.self) { preset in
                    let isSelected = viewModel.isPresetSelected(preset)
                    Button {
                        viewModel.applyPreset(preset)
                    } label: {
                        Text("\(preset)%")
                            .font(.system(size: 14, weight: .bold, design: .rounded))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(isSelected ? Color(red: 0.84, green: 0.69, blue: 0.33) : Color.white.opacity(0.18))
                }
            }
        }
        .padding(20)
        .background(Color.white.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var capabilityCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Platform Notes")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text(viewModel.state.capabilityMessage)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.78))

            Text(viewModel.brightnessModeText)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.66))

            Text(viewModel.notificationStatusText)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.66))

            Text(NSLocalizedString("capability_shortcuts", comment: "Shortcuts note"))
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.66))
        }
        .padding(20)
        .background(Color.white.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var statusText: String {
        switch viewModel.state.overlayState {
        case .running:
            return NSLocalizedString("status_running", comment: "Running state")
        case .stopped:
            return NSLocalizedString("status_stopped", comment: "Stopped state")
        }
    }
}

#Preview {
    let previewStore = MaskPreferencesStore()
    HomeView(
        viewModel: HomeViewModel(
            preferencesStore: previewStore,
            notificationPermissionService: NotificationPermissionService(),
            capabilityService: OverlayCapabilityService(),
            liveActivityService: MaskLiveActivityService(),
            brightnessService: MaskBrightnessService(preferencesStore: previewStore)
        )
    )
}

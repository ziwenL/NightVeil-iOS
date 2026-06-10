import Combine
import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var opacity: Double
    @Published private(set) var state: MaskHomeState
    @Published private(set) var notificationStatus: NotificationPermissionStatus
    @Published private(set) var capability: OverlayCapability

    private let preferencesStore: MaskPreferencesStore
    private let notificationPermissionService: NotificationPermissionServiceProtocol
    private let capabilityService: OverlayCapabilityServiceProtocol
    private let liveActivityService: MaskLiveActivityServiceProtocol

    init(
        preferencesStore: MaskPreferencesStore,
        notificationPermissionService: NotificationPermissionServiceProtocol,
        capabilityService: OverlayCapabilityServiceProtocol,
        liveActivityService: MaskLiveActivityServiceProtocol
    ) {
        self.preferencesStore = preferencesStore
        self.notificationPermissionService = notificationPermissionService
        self.capabilityService = capabilityService
        self.liveActivityService = liveActivityService

        let initialCapability = capabilityService.currentCapability()
        let initialNotificationStatus: NotificationPermissionStatus = preferencesStore.hasRequestedNotificationPermission ? .denied : .notDetermined
        let initialOpacity = preferencesStore.lastOpacity

        self.opacity = Double(initialOpacity)
        self.capability = initialCapability
        self.notificationStatus = initialNotificationStatus
        self.state = MaskHomeState.resolve(
            capability: initialCapability,
            notificationStatus: initialNotificationStatus,
            isRunning: preferencesStore.isRunning
        )
    }

    func onAppear() {
        Task {
            capability = capabilityService.currentCapability()
            notificationStatus = await notificationPermissionService.authorizationStatus()
            recalculateState()
        }
    }

    func primaryButtonTapped() {
        switch state.primaryAction {
        case .start:
            startMask()
        case .stop:
            stopMask()
        case .requestNotificationPermission:
            Task { await requestNotificationsThenStart() }
        case .unavailable:
            break
        }
    }

    func applyPreset(_ preset: Int) {
        updateOpacity(to: preset)
    }

    func updateOpacity(to newValue: Int) {
        let safeValue = MaskOpacity.coerce(newValue)
        opacity = Double(safeValue)
        preferencesStore.lastOpacity = safeValue

        if preferencesStore.isRunning {
            Task { await liveActivityService.update(opacity: safeValue) }
        }

        recalculateState()
    }

    var opacityValueText: String {
        "\(Int(opacity))%"
    }

    var lastUsedText: String {
        String(format: NSLocalizedString("last_used_format", comment: "Last used opacity"), Int(opacity))
    }

    var primaryButtonTitle: String {
        switch state.primaryAction {
        case .start:
            return NSLocalizedString("primary_start", comment: "Start button")
        case .stop:
            return NSLocalizedString("primary_stop", comment: "Stop button")
        case .requestNotificationPermission:
            return NSLocalizedString("primary_permission", comment: "Request permission button")
        case .unavailable:
            return NSLocalizedString("status_capability_unavailable", comment: "Unavailable state")
        }
    }

    private func startMask() {
        guard capability.supportsInAppDimming else {
            recalculateState()
            return
        }

        preferencesStore.isRunning = true
        Task { await liveActivityService.start(opacity: Int(opacity)) }
        recalculateState()
    }

    private func stopMask() {
        preferencesStore.isRunning = false
        Task { await liveActivityService.stop() }
        recalculateState()
    }

    private func requestNotificationsThenStart() async {
        preferencesStore.hasRequestedNotificationPermission = true
        let granted = await notificationPermissionService.requestAuthorization()
        notificationStatus = granted ? .authorized : .denied
        startMask()
    }

    private func recalculateState() {
        state = MaskHomeState.resolve(
            capability: capability,
            notificationStatus: notificationStatus,
            isRunning: preferencesStore.isRunning
        )
    }
}

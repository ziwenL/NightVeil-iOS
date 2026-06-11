import Combine
import Foundation

@MainActor
final class AppEnvironment: ObservableObject {
    let preferencesStore: MaskPreferencesStore
    let notificationPermissionService: NotificationPermissionServiceProtocol
    let capabilityService: OverlayCapabilityServiceProtocol
    let liveActivityService: MaskLiveActivityServiceProtocol
    let brightnessService: MaskBrightnessServiceProtocol

    init(
        preferencesStore: MaskPreferencesStore,
        notificationPermissionService: NotificationPermissionServiceProtocol,
        capabilityService: OverlayCapabilityServiceProtocol,
        liveActivityService: MaskLiveActivityServiceProtocol,
        brightnessService: MaskBrightnessServiceProtocol
    ) {
        self.preferencesStore = preferencesStore
        self.notificationPermissionService = notificationPermissionService
        self.capabilityService = capabilityService
        self.liveActivityService = liveActivityService
        self.brightnessService = brightnessService
    }

    static func bootstrap() -> AppEnvironment {
        let preferencesStore = MaskPreferencesStore()
        let capabilityService = OverlayCapabilityService()
        let liveActivityService = MaskLiveActivityService()
        let notificationPermissionService = NotificationPermissionService()
        let brightnessService = MaskBrightnessService(preferencesStore: preferencesStore)

        return AppEnvironment(
            preferencesStore: preferencesStore,
            notificationPermissionService: notificationPermissionService,
            capabilityService: capabilityService,
            liveActivityService: liveActivityService,
            brightnessService: brightnessService
        )
    }

    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(
            preferencesStore: preferencesStore,
            notificationPermissionService: notificationPermissionService,
            capabilityService: capabilityService,
            liveActivityService: liveActivityService,
            brightnessService: brightnessService
        )
    }
}

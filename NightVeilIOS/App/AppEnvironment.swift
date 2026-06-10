import Combine
import Foundation

@MainActor
final class AppEnvironment: ObservableObject {
    let preferencesStore: MaskPreferencesStore
    let notificationPermissionService: NotificationPermissionServiceProtocol
    let capabilityService: OverlayCapabilityServiceProtocol
    let liveActivityService: MaskLiveActivityServiceProtocol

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
    }

    static func bootstrap() -> AppEnvironment {
        let preferencesStore = MaskPreferencesStore()
        let capabilityService = OverlayCapabilityService()
        let liveActivityService = MaskLiveActivityService()
        let notificationPermissionService = NotificationPermissionService()

        return AppEnvironment(
            preferencesStore: preferencesStore,
            notificationPermissionService: notificationPermissionService,
            capabilityService: capabilityService,
            liveActivityService: liveActivityService
        )
    }

    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(
            preferencesStore: preferencesStore,
            notificationPermissionService: notificationPermissionService,
            capabilityService: capabilityService,
            liveActivityService: liveActivityService
        )
    }
}

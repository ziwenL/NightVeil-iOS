import Foundation

enum MaskPrimaryAction: Equatable {
    case start
    case stop
    case requestNotificationPermission
    case unavailable
}

enum MaskOverlayState: Equatable {
    case running
    case stopped
}

struct MaskHomeState: Equatable {
    let primaryAction: MaskPrimaryAction
    let overlayState: MaskOverlayState
    let capabilityMessage: String

    static func resolve(
        capability: OverlayCapability,
        notificationStatus: NotificationPermissionStatus,
        isRunning: Bool
    ) -> MaskHomeState {
        if !capability.supportsInAppDimming {
            return MaskHomeState(
                primaryAction: .unavailable,
                overlayState: .stopped,
                capabilityMessage: capability.summary
            )
        }

        if isRunning {
            return MaskHomeState(
                primaryAction: .stop,
                overlayState: .running,
                capabilityMessage: capability.summary
            )
        }

        if notificationStatus == .notDetermined {
            return MaskHomeState(
                primaryAction: .requestNotificationPermission,
                overlayState: .stopped,
                capabilityMessage: capability.summary
            )
        }

        return MaskHomeState(
            primaryAction: .start,
            overlayState: .stopped,
            capabilityMessage: capability.summary
        )
    }
}

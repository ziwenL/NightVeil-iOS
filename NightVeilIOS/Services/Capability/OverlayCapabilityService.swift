import Foundation

struct OverlayCapability: Equatable {
    let supportsInAppDimming: Bool
    let supportsLiveActivity: Bool
    let supportsAppShortcuts: Bool
    let supportsGlobalOverlay: Bool
    let summary: String
}

protocol OverlayCapabilityServiceProtocol {
    func currentCapability() -> OverlayCapability
}

struct OverlayCapabilityService: OverlayCapabilityServiceProtocol {
    func currentCapability() -> OverlayCapability {
        let supportsLiveActivity: Bool
        if #available(iOS 16.1, *) {
            supportsLiveActivity = true
        } else {
            supportsLiveActivity = false
        }

        let supportsAppShortcuts: Bool
        if #available(iOS 16.0, *) {
            supportsAppShortcuts = true
        } else {
            supportsAppShortcuts = false
        }

        return OverlayCapability(
            supportsInAppDimming: true,
            supportsLiveActivity: supportsLiveActivity,
            supportsAppShortcuts: supportsAppShortcuts,
            supportsGlobalOverlay: false,
            summary: NSLocalizedString(
                "capability_in_app",
                comment: "Foreground dimming capability summary"
            )
        )
    }
}

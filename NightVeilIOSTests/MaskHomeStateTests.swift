import XCTest
@testable import NightVeilIOS

final class MaskHomeStateTests: XCTestCase {
    func testRunningStateUsesStopAction() {
        let capability = OverlayCapability(
            supportsInAppDimming: true,
            supportsLiveActivity: true,
            supportsAppShortcuts: true,
            supportsGlobalOverlay: false,
            summary: "In-app only"
        )

        let state = MaskHomeState.resolve(
            capability: capability,
            notificationStatus: .authorized,
            isRunning: true
        )

        XCTAssertEqual(state.primaryAction, .stop)
        XCTAssertEqual(state.overlayState, .running)
    }

    func testNotDeterminedNotificationPrefersPermissionAction() {
        let capability = OverlayCapability(
            supportsInAppDimming: true,
            supportsLiveActivity: false,
            supportsAppShortcuts: false,
            supportsGlobalOverlay: false,
            summary: "In-app only"
        )

        let state = MaskHomeState.resolve(
            capability: capability,
            notificationStatus: .notDetermined,
            isRunning: false
        )

        XCTAssertEqual(state.primaryAction, .requestNotificationPermission)
        XCTAssertEqual(state.overlayState, .stopped)
    }

    func testUnavailableCapabilityBlocksStartPath() {
        let capability = OverlayCapability(
            supportsInAppDimming: false,
            supportsLiveActivity: false,
            supportsAppShortcuts: false,
            supportsGlobalOverlay: false,
            summary: "Unavailable"
        )

        let state = MaskHomeState.resolve(
            capability: capability,
            notificationStatus: .authorized,
            isRunning: false
        )

        XCTAssertEqual(state.primaryAction, .unavailable)
        XCTAssertEqual(state.overlayState, .stopped)
    }
}

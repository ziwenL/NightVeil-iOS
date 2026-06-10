import XCTest
@testable import NightVeilIOS

final class OverlayCapabilityServiceTests: XCTestCase {
    func testCurrentCapabilityAlwaysStartsFromInAppMode() {
        let capability = OverlayCapabilityService().currentCapability()

        XCTAssertTrue(capability.supportsInAppDimming)
        XCTAssertFalse(capability.supportsGlobalOverlay)
        XCTAssertFalse(capability.summary.isEmpty)
    }
}

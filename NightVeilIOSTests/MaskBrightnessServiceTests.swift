import XCTest
@testable import NightVeilIOS

final class MaskBrightnessServiceTests: XCTestCase {
    func testEngageCapturesOriginalBrightnessOnceAndDimsFromBaseline() {
        let defaults = UserDefaults(suiteName: #function)!
        defaults.removePersistentDomain(forName: #function)
        let store = MaskPreferencesStore(defaults: defaults)
        let screen = TestScreenBrightnessControlling(brightness: 0.8)
        let service = MaskBrightnessService(preferencesStore: store, screen: screen)

        service.engage(opacity: 50)

        XCTAssertTrue(store.isManagingSystemBrightness)
        XCTAssertEqual(store.managedSystemBrightness ?? -1, 0.8, accuracy: 0.0001)
        XCTAssertEqual(screen.maskBrightnessValue, 0.4, accuracy: 0.0001)

        service.update(opacity: 80)

        XCTAssertEqual(store.managedSystemBrightness ?? -1, 0.8, accuracy: 0.0001)
        XCTAssertEqual(screen.maskBrightnessValue, 0.16, accuracy: 0.0001)
    }

    func testRestoreReturnsBrightnessAndClearsManagedState() {
        let defaults = UserDefaults(suiteName: #function)!
        defaults.removePersistentDomain(forName: #function)
        let store = MaskPreferencesStore(defaults: defaults)
        let screen = TestScreenBrightnessControlling(brightness: 0.7)
        let service = MaskBrightnessService(preferencesStore: store, screen: screen)

        service.engage(opacity: 65)
        XCTAssertNotEqual(screen.maskBrightnessValue, 0.7, accuracy: 0.0001)

        service.restore()

        XCTAssertFalse(store.isManagingSystemBrightness)
        XCTAssertNil(store.managedSystemBrightness)
        XCTAssertEqual(screen.maskBrightnessValue, 0.7, accuracy: 0.0001)
    }
}

private final class TestScreenBrightnessControlling: ScreenBrightnessControlling {
    var maskBrightnessValue: Double

    init(brightness: Double) {
        self.maskBrightnessValue = brightness
    }
}

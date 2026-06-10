import XCTest
@testable import NightVeilIOS

final class MaskOpacityTests: XCTestCase {
    func testCoerceKeepsValueInsideAllowedRange() {
        XCTAssertEqual(MaskOpacity.coerce(-1), 20)
        XCTAssertEqual(MaskOpacity.coerce(45), 45)
        XCTAssertEqual(MaskOpacity.coerce(100), 90)
    }

    func testIncreaseAndDecreaseRespectStep() {
        XCTAssertEqual(MaskOpacity.increase(50), 60)
        XCTAssertEqual(MaskOpacity.increase(88), 90)
        XCTAssertEqual(MaskOpacity.decrease(50), 40)
        XCTAssertEqual(MaskOpacity.decrease(21), 20)
    }

    func testPresetsMatchAndroidBaseline() {
        XCTAssertEqual(MaskOpacity.presets, [30, 50, 65, 80])
        XCTAssertTrue(MaskOpacity.isPreset(65))
        XCTAssertFalse(MaskOpacity.isPreset(57))
    }
}

import Foundation
import UIKit

protocol ScreenBrightnessControlling: AnyObject {
    var maskBrightnessValue: Double { get set }
}

extension UIScreen: ScreenBrightnessControlling {
    var maskBrightnessValue: Double {
        get { Double(brightness) }
        set { brightness = CGFloat(newValue) }
    }
}

protocol MaskBrightnessServiceProtocol {
    var isApplyingSystemBrightness: Bool { get }

    func engage(opacity: Int)
    func update(opacity: Int)
    func suspend()
    func restore()
}

final class MaskBrightnessService: MaskBrightnessServiceProtocol {
    private let preferencesStore: MaskPreferencesStore
    private let screen: ScreenBrightnessControlling

    init(
        preferencesStore: MaskPreferencesStore,
        screen: ScreenBrightnessControlling = UIScreen.main
    ) {
        self.preferencesStore = preferencesStore
        self.screen = screen
    }

    var isApplyingSystemBrightness: Bool {
        preferencesStore.isManagingSystemBrightness
    }

    func engage(opacity: Int) {
        let baseline = captureBaselineIfNeeded()
        screen.maskBrightnessValue = Self.targetBrightness(
            opacity: opacity,
            baselineBrightness: baseline
        )
    }

    func update(opacity: Int) {
        guard let baseline = preferencesStore.managedSystemBrightness else {
            engage(opacity: opacity)
            return
        }

        screen.maskBrightnessValue = Self.targetBrightness(
            opacity: opacity,
            baselineBrightness: baseline
        )
    }

    func suspend() {
        restore()
    }

    func restore() {
        guard preferencesStore.isManagingSystemBrightness else { return }

        if let baseline = preferencesStore.managedSystemBrightness {
            screen.maskBrightnessValue = Self.clampBrightness(baseline)
        }

        preferencesStore.managedSystemBrightness = nil
        preferencesStore.isManagingSystemBrightness = false
    }

    private func captureBaselineIfNeeded() -> Double {
        if let baseline = preferencesStore.managedSystemBrightness {
            return baseline
        }

        let baseline = Self.clampBrightness(screen.maskBrightnessValue)
        preferencesStore.managedSystemBrightness = baseline
        preferencesStore.isManagingSystemBrightness = true
        return baseline
    }

    private static func clampBrightness(_ value: Double) -> Double {
        min(max(value, 0.02), 1.0)
    }

    private static func targetBrightness(
        opacity: Int,
        baselineBrightness: Double
    ) -> Double {
        let safeOpacity = Double(MaskOpacity.coerce(opacity))
        let baseline = clampBrightness(baselineBrightness)
        let multiplier = max(0.1, 1.0 - (safeOpacity / 100.0))
        return clampBrightness(baseline * multiplier)
    }
}

import Foundation

enum MaskOpacity {
    static let minimum = 20
    static let maximum = 90
    static let defaultValue = 50
    static let step = 10
    static let presets = [30, 50, 65, 80]

    static func coerce(_ value: Int) -> Int {
        min(max(value, minimum), maximum)
    }

    static func increase(_ value: Int) -> Int {
        coerce(value + step)
    }

    static func decrease(_ value: Int) -> Int {
        coerce(value - step)
    }

    static func isPreset(_ value: Int) -> Bool {
        presets.contains(value)
    }
}

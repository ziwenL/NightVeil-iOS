import Foundation

final class MaskPreferencesStore {
    private enum Keys {
        static let lastOpacity = "last_opacity"
        static let isRunning = "is_running"
        static let hasRequestedNotificationPermission = "has_requested_notification_permission"
    }

    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var lastOpacity: Int {
        get { MaskOpacity.coerce(defaults.integer(forKey: Keys.lastOpacity) == 0 ? MaskOpacity.defaultValue : defaults.integer(forKey: Keys.lastOpacity)) }
        set { defaults.set(MaskOpacity.coerce(newValue), forKey: Keys.lastOpacity) }
    }

    var isRunning: Bool {
        get { defaults.bool(forKey: Keys.isRunning) }
        set { defaults.set(newValue, forKey: Keys.isRunning) }
    }

    var hasRequestedNotificationPermission: Bool {
        get { defaults.bool(forKey: Keys.hasRequestedNotificationPermission) }
        set { defaults.set(newValue, forKey: Keys.hasRequestedNotificationPermission) }
    }
}

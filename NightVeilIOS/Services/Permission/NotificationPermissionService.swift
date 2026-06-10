import Foundation
import UserNotifications

enum NotificationPermissionStatus: Equatable {
    case authorized
    case denied
    case notDetermined
}

protocol NotificationPermissionServiceProtocol {
    func authorizationStatus() async -> NotificationPermissionStatus
    func requestAuthorization() async -> Bool
}

struct NotificationPermissionService: NotificationPermissionServiceProtocol {
    func authorizationStatus() async -> NotificationPermissionStatus {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        switch settings.authorizationStatus {
        case .authorized, .provisional, .ephemeral:
            return .authorized
        case .denied:
            return .denied
        case .notDetermined:
            return .notDetermined
        @unknown default:
            return .denied
        }
    }

    func requestAuthorization() async -> Bool {
        do {
            return try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound])
        } catch {
            return false
        }
    }
}

import Foundation

#if canImport(AppIntents)
import AppIntents

@available(iOS 16.0, *)
struct StartNightVeilIntent: AppIntent {
    static var title: LocalizedStringResource = "Start Night Veil"

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let store = MaskPreferencesStore()
        let activityService = MaskLiveActivityService()
        store.isRunning = true
        await activityService.start(opacity: store.lastOpacity)
        return .result(dialog: "Night Veil was marked as running.")
    }
}

@available(iOS 16.0, *)
struct StopNightVeilIntent: AppIntent {
    static var title: LocalizedStringResource = "Stop Night Veil"

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let store = MaskPreferencesStore()
        let activityService = MaskLiveActivityService()
        store.isRunning = false
        await activityService.stop()
        return .result(dialog: "Night Veil was marked as stopped.")
    }
}

@available(iOS 16.0, *)
struct IncreaseNightVeilIntent: AppIntent {
    static var title: LocalizedStringResource = "Increase Night Veil"

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let store = MaskPreferencesStore()
        let activityService = MaskLiveActivityService()
        store.lastOpacity = MaskOpacity.increase(store.lastOpacity)
        if store.isRunning {
            await activityService.update(opacity: store.lastOpacity)
        }
        return .result(dialog: "Night Veil intensity increased.")
    }
}

@available(iOS 16.0, *)
struct DecreaseNightVeilIntent: AppIntent {
    static var title: LocalizedStringResource = "Decrease Night Veil"

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let store = MaskPreferencesStore()
        let activityService = MaskLiveActivityService()
        store.lastOpacity = MaskOpacity.decrease(store.lastOpacity)
        if store.isRunning {
            await activityService.update(opacity: store.lastOpacity)
        }
        return .result(dialog: "Night Veil intensity decreased.")
    }
}

@available(iOS 16.0, *)
struct MaskAppShortcutsProvider: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        [
            AppShortcut(
                intent: StartNightVeilIntent(),
                phrases: ["Start Night Veil in \(.applicationName)"]
            ),
            AppShortcut(
                intent: StopNightVeilIntent(),
                phrases: ["Stop Night Veil in \(.applicationName)"]
            ),
            AppShortcut(
                intent: IncreaseNightVeilIntent(),
                phrases: ["Increase Night Veil in \(.applicationName)"]
            ),
            AppShortcut(
                intent: DecreaseNightVeilIntent(),
                phrases: ["Decrease Night Veil in \(.applicationName)"]
            )
        ]
    }
}
#endif

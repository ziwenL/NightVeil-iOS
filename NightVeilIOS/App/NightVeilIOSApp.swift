import SwiftUI

@main
struct NightVeilIOSApp: App {
    @StateObject private var environment = AppEnvironment.bootstrap()

    var body: some Scene {
        WindowGroup {
            HomeView(viewModel: environment.makeHomeViewModel())
        }
    }
}

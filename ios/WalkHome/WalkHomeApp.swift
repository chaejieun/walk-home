import SwiftUI

@main
struct WalkHomeApp: App {
    @State private var store = SettingsStore()

    var body: some Scene {
        WindowGroup {
            HomeView().environment(store)
        }
    }
}

import SwiftUI

@main
struct TimeTrackApp: App {
    @Environment(\.openSettings) private var openSettings

    var body: some Scene {
        MenuBarExtra {
            MenuBarView()
        } label: {
            // Icon is managed by TimerService in later steps
            Image(systemName: "clock")
        }
        .menuBarExtraStyle(.window)

        Settings {
            PreferencesView()
        }
    }
}

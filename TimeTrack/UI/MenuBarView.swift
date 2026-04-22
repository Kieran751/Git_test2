import SwiftUI

struct MenuBarView: View {
    @Environment(\.openSettings) private var openSettings

    var body: some View {
        VStack(spacing: 0) {
            // Current timer status
            VStack(alignment: .leading, spacing: 4) {
                Text("No timer running")
                    .font(.headline)
                Text("Start a project with ⌃⌥1–9")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()

            Divider()

            // Today's entries placeholder
            Text("No entries today")
                .foregroundStyle(.secondary)
                .font(.caption)
                .padding()

            Divider()

            // Footer actions
            VStack(spacing: 0) {
                Button("Preferences…") {
                    openSettings()
                    NSApplication.shared.activate(ignoringOtherApps: true)
                }
                .keyboardShortcut(",", modifiers: .command)
                .buttonStyle(.plain)
                .padding(.horizontal)
                .padding(.vertical, 6)

                Divider()

                Button("Quit TimeTrack") {
                    NSApplication.shared.terminate(nil)
                }
                .keyboardShortcut("q", modifiers: .command)
                .buttonStyle(.plain)
                .padding(.horizontal)
                .padding(.vertical, 6)
            }
        }
        .frame(width: 320)
    }
}

import SwiftUI

struct PreferencesView: View {
    var body: some View {
        TabView {
            GeneralTab()
                .tabItem { Label("General", systemImage: "gear") }

            ProjectsTab()
                .tabItem { Label("Projects", systemImage: "folder") }

            HotkeysTab()
                .tabItem { Label("Hotkeys", systemImage: "keyboard") }

            DataTab()
                .tabItem { Label("Data", systemImage: "internaldrive") }
        }
        .frame(width: 600, height: 440)
    }
}

// MARK: - Tab placeholders (implemented in step 6)

private struct GeneralTab: View {
    var body: some View {
        Form {
            Text("General settings — coming in step 6")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

private struct ProjectsTab: View {
    var body: some View {
        Form {
            Text("Project management — coming in step 6")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

private struct HotkeysTab: View {
    var body: some View {
        Form {
            Text("Hotkey remapping — coming in step 6")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

private struct DataTab: View {
    var body: some View {
        Form {
            Text("Data export / reset — coming in step 6")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

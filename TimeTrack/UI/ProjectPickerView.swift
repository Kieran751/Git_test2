import SwiftUI

struct ProjectPickerView: View {
    @Binding var isPresented: Bool

    var body: some View {
        VStack {
            Text("Project Picker")
                .font(.headline)
            Text("Fuzzy search — coming in step 7")
                .foregroundStyle(.secondary)
        }
        .frame(width: 320, height: 200)
        .padding()
    }
}

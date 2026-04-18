import SwiftUI

struct NoteInputView: View {
    @Binding var isPresented: Bool

    var body: some View {
        VStack {
            Text("Add Note")
                .font(.headline)
            Text("Floating input — coming in step 7")
                .foregroundStyle(.secondary)
        }
        .frame(width: 320, height: 120)
        .padding()
    }
}

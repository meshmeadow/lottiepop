import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "play.circle.fill")
                .resizable()
                .frame(width: 80, height: 80)
                .foregroundColor(.accentColor)

            Text("Lottie Quick Look")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Preview Lottie animations with spacebar in Finder")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Divider()
                .padding(.vertical)

            VStack(alignment: .leading, spacing: 12) {
                Label("Select any .json Lottie file in Finder", systemImage: "doc.badge.plus")
                Label("Press spacebar to preview", systemImage: "space")
                Label("Animation plays automatically", systemImage: "play.fill")
            }
            .font(.callout)

            Spacer()

            Text("This app provides the Quick Look extension.\nKeep it installed for the preview to work.")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(40)
        .frame(minWidth: 400, minHeight: 350)
    }
}

#Preview {
    ContentView()
}

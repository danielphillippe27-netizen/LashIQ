import SwiftUI

struct LashMapScreen: View {
  var body: some View {
    ZStack {
      GlassBackground()
      VStack(alignment: .leading, spacing: 16) {
        Text("Lash Map").font(.title.bold())
        GlassCard {
          VStack(alignment: .leading, spacing: 8) {
            Text("No map yet").bold()
            Text("Scan a face to generate a custom map, then edit lengths/curls here.")
              .foregroundStyle(.secondary)
          }
        }
        Spacer()
      }
      .padding()
    }
  }
}

#Preview { LashMapScreen() }

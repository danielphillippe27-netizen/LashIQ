import SwiftUI

struct BookingScreen: View {
  var body: some View {
    ZStack {
      GlassBackground()
      VStack(alignment: .leading, spacing: 16) {
        Text("Booking").font(.title.bold())
        GlassCard {
          VStack(alignment: .leading, spacing: 8) {
            Text("Calendar coming soon").bold()
            Text("Create sessions, track fills, and print lash maps after each booking.")
              .foregroundStyle(.secondary)
          }
        }
        Spacer()
      }
      .padding()
    }
  }
}

#Preview { BookingScreen() }

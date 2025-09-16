import SwiftUI

struct ClientsScreen: View {
  var body: some View {
    ZStack {
      GlassBackground()
      VStack(alignment: .leading, spacing: 16) {
        Text("Clients").font(.title.bold())
        GlassCard {
          VStack(alignment: .leading, spacing: 8) {
            Text("No clients yet").bold()
            Text("We’ll hook this to Supabase to list/add clients.")
              .foregroundStyle(.secondary)
          }
        }
        Spacer()
      }
      .padding()
    }
  }
}

#Preview { ClientsScreen() }

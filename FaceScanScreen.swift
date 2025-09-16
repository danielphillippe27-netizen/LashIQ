import SwiftUI

struct FaceScanScreen: View {
  @State private var showScanner = false

  var body: some View {
    ZStack {
      GlassBackground()
      VStack(spacing: 16) {
        Text("Face Scan").font(.title.bold())

        GlassCard {
          VStack(spacing: 8) {
            Text("Align your face in the ring")
            Text("Tap Start to begin a quick 3D scan")
              .foregroundStyle(.secondary)
          }
        }

        Button {
          showScanner = true
        } label: {
          Text("Start Scan")
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
        .padding(.horizontal)

        Spacer()
      }
      .padding()
    }
    .sheet(isPresented: $showScanner) {
      Text("Scanner comes next 🔜") // we’ll swap to ARKit soon
        .padding()
    }
  }
}

#Preview { FaceScanScreen() }

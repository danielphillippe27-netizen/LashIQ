import SwiftUI

struct ContentView: View {
  var body: some View {
    TabView {
      FaceScanScreen()
        .tabItem { Label("Face Scan", systemImage: "camera.viewfinder") }

      LashMapScreen()
        .tabItem { Label("Lash Map", systemImage: "eye") } // swap to "eyebrow" if available

      ClientsScreen()
        .tabItem { Label("Clients", systemImage: "person.2") }

      BookingScreen()
        .tabItem { Label("Booking", systemImage: "calendar") }
    }
  }
}

#Preview { ContentView() }

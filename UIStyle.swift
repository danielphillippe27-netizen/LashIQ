import SwiftUI

struct GlassBackground: View {
  var body: some View {
    LinearGradient(
      colors: [Color.purple.opacity(0.25), Color.indigo.opacity(0.25)],
      startPoint: .topLeading, endPoint: .bottomTrailing
    )
    .ignoresSafeArea()
  }
}

struct GlassCard<Content: View>: View {
  let content: () -> Content
  init(@ViewBuilder content: @escaping () -> Content) { self.content = content }

  var body: some View {
    content()
      .padding(16)
      .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
      .overlay(
        RoundedRectangle(cornerRadius: 20)
          .strokeBorder(.white.opacity(0.2), lineWidth: 1)
      )
      .shadow(color: .black.opacity(0.12), radius: 18, x: 0, y: 10)
  }
}

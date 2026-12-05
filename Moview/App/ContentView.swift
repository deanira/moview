import SwiftUI
import Playgrounds

struct ContentView: View {
  var body: some View {
    NavigationStack {
      GenreView()
        .navigationTitle("Discover Movies")
    }
  }
}

#Preview {
  ContentView()
}

#Playground {
  _ = 1 + 2
}

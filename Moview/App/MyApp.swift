import SwiftUI

@main struct MyApp: App {
  @StateObject private var genrePresenter: GenrePresenter

  init() {
    let injection = Injection()
    _genrePresenter = StateObject(wrappedValue: injection.provideGenrePresenter())
  }

  var body: some Scene {
    WindowGroup {
      ContentView()
        .environmentObject(genrePresenter)
    }
  }
}

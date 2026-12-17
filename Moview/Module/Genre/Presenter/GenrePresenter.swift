//
//  GenrePresenter.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
public class GenrePresenter: ObservableObject {
  private var cancellables: Set<AnyCancellable> = []
  private let router = GenreRouter()
  private let genreUseCase: GenreUseCase

  @Published var genresState: DataState<[GenreModel]> = .idle
  @Published var genre: Int?

  public init(genreUseCase: GenreUseCase) {
    self.genreUseCase = genreUseCase
  }

  func fetchGenres() async {
    do {
      self.genresState = .loading
      let genres = try await genreUseCase.getGenre()
      self.genresState = .loaded(genres)
    } catch {
      self.genresState = .failed(error)
    }
  }

  func navigationLinkBuilder<Content: View>(
    genre: GenreModel,
    @ViewBuilder content: () -> Content
  ) -> some View {
    NavigationLink(destination: router.makeMovieListView(genre: genre)) {
      content()
    }.buttonStyle(PlainButtonStyle())
  }
}

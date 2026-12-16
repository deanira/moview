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

  func fetchGenres() {
    self.genresState = .loading
    genreUseCase.getGenre()
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        if case .failure(let error) = completion {
          self.genresState = .failed(error)
        }
      }, receiveValue: { [weak self] genres in
        guard let self else { return }
        self.genresState = .loaded(genres)
      })
      .store(in: &cancellables)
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

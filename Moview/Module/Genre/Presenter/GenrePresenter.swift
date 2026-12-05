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

  @Published var genres: [GenreModel] = []

  @Published var genre: Int?

  @Published var isLoading: Bool = false
  @Published var isError: Bool = false
  @Published var error: Error = EmptyError.empty

  public init(genreUseCase: GenreUseCase) {
    self.genreUseCase = genreUseCase
  }

  func fetchGenres() {
    self.isLoading = true
    self.isError = false
    self.error = EmptyError.empty

    genreUseCase.getGenre()
      .receive(on: DispatchQueue.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        switch completion {
        case .failure(let error):
          self.isError = true
          self.isLoading = false
          self.error = error
        case .finished:
          self.isLoading = false
        }
      }, receiveValue: { [weak self] genres in
        guard let self else { return }
        self.genres = genres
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

//
//  MovieListPresenter.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine
import SwiftUI

@MainActor
public class MovieListPresenter: ObservableObject {
  private var cancellables: Set<AnyCancellable> = []
  private let router = MovieListRouter()
  private let discoverUseCase: DiscoverUseCase
  var genre: GenreModel?

  @Published var moviesState: DataState<[MovieModel]> = .idle
  @Published var moviesPaginator = Paginator<MovieModel>(currentPage: 1)

  public init(discoverUseCase: DiscoverUseCase) {
    self.discoverUseCase = discoverUseCase
  }

  func fetchMovieList() {
    guard let genre else { return }
    self.moviesState = .loading

    discoverUseCase.getDiscover(genre: genre.id, page: moviesPaginator.currentPage)
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        switch completion {
        case .failure(let error):
          self.moviesState = .failed(error)
        case .finished:
          break
        }
      }, receiveValue: { [weak self] result in
        guard let self else { return }
        self.moviesState = .loaded([])
        moviesPaginator = moviesPaginator.receiving(result.movies, hasMore: result.hasNextPage)
      })
      .store(in: &cancellables)
  }

  func loadMoreIfNeeded(current movie: MovieModel) {
    guard moviesPaginator.shouldLoadMore(current: movie) else { return }
    fetchMovieList()
  }

  func navigationLinkBuilder<Content: View>(
    movie: MovieModel,
    @ViewBuilder content: () -> Content
  ) -> some View {
    NavigationLink(destination: router.makeDetailView(movie: movie)) {
      content()
    }.buttonStyle(PlainButtonStyle())
  }
}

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

  func fetchMovieList() async {
    guard let genre else { return }
    do {
      self.moviesState = .loading
      let movies = try await discoverUseCase.getDiscover(genre: genre.id, page: moviesPaginator.currentPage)
      self.moviesState = .loaded([])
      moviesPaginator = moviesPaginator.receiving(movies.movies, hasMore: movies.hasNextPage)
    } catch {
      self.moviesState = .failed(error)
    }
  }

  func loadMoreIfNeeded(current movie: MovieModel) {
    guard moviesPaginator.shouldLoadMore(current: movie) else { return }
    Task { await fetchMovieList() }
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

//
//  MovieDetailPresenter.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine
import Foundation
import SwiftUI

@MainActor
public class MovieDetailPresenter: ObservableObject {
  private var cancellables: Set<AnyCancellable> = []
  private let router = MovieDetailRouter()

  private let detailUseCase: DetailUseCase

  @Published var movieState: DataState<MovieDetailModel> = .idle

  public init(detailUseCase: DetailUseCase) {
    self.detailUseCase = detailUseCase
  }

  func fetchMovieDetail(id: Int) async {
    do {
      self.movieState = .loading
      let movie = try await detailUseCase.getDetail(id: id)
      self.movieState = .loaded(movie)
    } catch {
      self.movieState = .failed(error)
    }
  }

  func navigationLinkBuilder<Content: View>(
    movieId: Int,
    @ViewBuilder content: () -> Content
  ) -> some View {
    NavigationLink(
      destination: router.makeReviewListView(
        movieId: movieId,
        firstPageReviews: movieState.result?.reviews
      )
    ) {
      content()
    }.buttonStyle(PlainButtonStyle())
  }
}

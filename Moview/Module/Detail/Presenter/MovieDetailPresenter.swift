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
  private let castUseCase: CastUseCase
  private let videoUseCase: VideoUseCase

  @Published var movie: MovieDetailModel?
  @Published var isLoadingMovie = false
  @Published var isMovieError = false
  @Published var movieError: Error = EmptyError.empty

  @Published var casts: [CastModel] = []
  @Published var isLoadingCast = false
  @Published var isCastError = false
  @Published var castError: Error = EmptyError.empty

  @Published var trailerKey: String?
  @Published var isLoadingTrailer = false
  @Published var isTrailerError = false
  @Published var trailerError: Error = EmptyError.empty

  public init(detailUseCase: DetailUseCase, castUseCase: CastUseCase, videoUseCase: VideoUseCase) {
    self.detailUseCase = detailUseCase
    self.castUseCase = castUseCase
    self.videoUseCase = videoUseCase
  }

  func fetchMovieDetail(id: Int) {
    self.isLoadingMovie = true
    self.isMovieError = false
    self.movieError = EmptyError.empty

    detailUseCase.getDetail(id: id)
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        switch completion {
        case .failure(let error):
          self.isLoadingMovie = false
          self.isMovieError = true
          self.movieError = error
        case .finished:
          self.isLoadingMovie = false
        }
      }, receiveValue: { [weak self] movie in
        guard let self else { return }
        self.movie = movie
      })
      .store(in: &cancellables)
  }

  func fetchCasts(id: Int) {
    self.isLoadingCast = true
    self.isCastError = false
    self.castError = EmptyError.empty

    castUseCase.getCast(movieId: id)
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        switch completion {
        case .failure(let error):
          self.isLoadingCast = false
          self.isCastError = true
          self.castError = error
        case .finished:
          self.isLoadingCast = false
        }
      }, receiveValue: { [weak self] casts in
        guard let self else { return }
        self.casts = casts
      })
      .store(in: &cancellables)
  }

  func fetchTrailer(id: Int) {
    self.isLoadingTrailer = true
    self.isTrailerError = false
    self.trailerError = EmptyError.empty

    videoUseCase.getVideos(movieId: id)
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        switch completion {
        case .failure(let error):
          self.isLoadingTrailer = false
          self.isTrailerError = true
          self.trailerError = error
        case .finished:
          self.isLoadingTrailer = false
        }
      }, receiveValue: { [weak self] videos in
        guard let self else { return }
        self.trailerKey = videos.bestTrailerKey
      })
      .store(in: &cancellables)
  }

  func navigationLinkBuilder<Content: View>(
    movieId: Int,
    @ViewBuilder content: () -> Content
  ) -> some View {
    NavigationLink(destination: router.makeReviewListView(movieId: movieId)) {
      content()
    }.buttonStyle(PlainButtonStyle())
  }
}

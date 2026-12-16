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

  @Published var movieState: DataState<MovieDetailModel> = .idle
  @Published var castsState: DataState<[CastModel]> = .idle
  @Published var trailerKeyState: DataState<String> = .idle

  public init(detailUseCase: DetailUseCase, castUseCase: CastUseCase, videoUseCase: VideoUseCase) {
    self.detailUseCase = detailUseCase
    self.castUseCase = castUseCase
    self.videoUseCase = videoUseCase
  }

  func fetchMovieDetail(id: Int) {
    self.movieState = .loading

    detailUseCase.getDetail(id: id)
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        if case .failure(let error) = completion {
          self.movieState = .failed(error)
        }
      }, receiveValue: { [weak self] movie in
        guard let self else { return }
        self.movieState = .loaded(movie)
      })
      .store(in: &cancellables)
  }

  func fetchCasts(id: Int) {
    self.castsState = .loading

    castUseCase.getCast(movieId: id)
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        if case .failure(let error) = completion {
          self.castsState = .failed(error)
        }
      }, receiveValue: { [weak self] casts in
        guard let self else { return }
        self.castsState = .loaded(casts)
      })
      .store(in: &cancellables)
  }

  func fetchTrailer(id: Int) {
    self.trailerKeyState = .loading

    videoUseCase.getVideos(movieId: id)
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        switch completion {
        case .failure(let error):
          self.trailerKeyState = .failed(error)
        case .finished:
          break
        }
      }, receiveValue: { [weak self] videos in
        guard let self else { return }
        self.trailerKeyState = .loaded(videos.bestTrailerKey ?? "")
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

//
//  ReviewPresenter.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Combine
import SwiftUI

@MainActor
public class ReviewListPresenter: ObservableObject {
  private var cancellables: Set<AnyCancellable> = []
  private let router = ReviewListRouter()
  private let reviewUseCase: ReviewUseCase
  var movieId: Int?

  @Published var reviewsState: DataState<[ReviewModel]> = .idle
  @Published var reviews: [ReviewModel] = []
  private var page = 1
  private var hasNextPage = true

  public init(reviewUseCase: ReviewUseCase) {
    self.reviewUseCase = reviewUseCase
  }

  func fetchReviews() {
    guard let movieId else { return }
    self.reviewsState = .loading

    reviewUseCase.getReviews(movieId: movieId, page: page)
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { [weak self] completion in
        guard let self else { return }
        switch completion {
        case .failure(let error):
          self.reviewsState = .failed(error)
        case .finished:
          break
        }
      }, receiveValue: { [weak self] result in
        guard let self else { return }
        self.reviewsState = .loaded(result.reviews)
        self.reviews.append(contentsOf: result.reviews)
        self.hasNextPage = result.hasNextPage
        self.page += 1
      })
      .store(in: &cancellables)
  }

  func loadMoreIfNeeded(current review: ReviewModel) {
    guard reviews.suffix(3).contains(where: { $0.id == review.id }) && hasNextPage else { return }
    fetchReviews()
  }

  func navigationLinkBuilder<Content: View>(
    review: ReviewModel,
    @ViewBuilder content: () -> Content
  ) -> some View {
    NavigationLink(destination: router.makeDetailView(review: review)) {
      content()
    }.buttonStyle(PlainButtonStyle())
  }
}

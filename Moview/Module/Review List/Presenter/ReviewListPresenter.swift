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
  @Published var reviewsPaginator = Paginator<ReviewModel>(currentPage: 1)

  public init(reviewUseCase: ReviewUseCase) {
    self.reviewUseCase = reviewUseCase
  }

  func fetchReviews() {
    guard let movieId else { return }
    self.reviewsState = .loading

    reviewUseCase.getReviews(movieId: movieId, page: reviewsPaginator.currentPage)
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
        self.reviewsState = .loaded([])
        self.reviewsPaginator = reviewsPaginator.receiving(result.reviews, hasMore: result.hasNextPage)
      })
      .store(in: &cancellables)
  }

  func loadMoreIfNeeded(current review: ReviewModel) {
    guard reviewsPaginator.shouldLoadMore(current: review) else { return }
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

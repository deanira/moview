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

  @Published var reviewsState: DataState<Bool> = .idle
  @Published var reviewsPaginator = Paginator<ReviewModel>() // initial value but then to be set by router

  public init(reviewUseCase: ReviewUseCase) {
    self.reviewUseCase = reviewUseCase
  }

  func fetchReviews() async {
    guard let movieId, let nextPage = reviewsPaginator.nextPage else { return }
    do {
      self.reviewsState = .loading
      let result = try await reviewUseCase.getReviews(movieId: movieId, page: nextPage)
      self.reviewsState = .loaded(true)
      self.reviewsPaginator = reviewsPaginator.receiving(result.items, hasMore: result.hasNextPage)
    } catch {
      self.reviewsState = .failed(error)
    }
  }

  func loadMoreIfNeeded(current review: ReviewModel) {
    guard reviewsPaginator.shouldLoadMore(current: review) else { return }
    Task { await fetchReviews() }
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

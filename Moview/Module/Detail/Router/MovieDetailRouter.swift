//
//  MovieListRouter.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Foundation
import SwiftUI

public class MovieDetailRouter {
  public func makeReviewListView(movieId: Int, firstPageReviews: Page<ReviewModel>?) -> some View {
    let reviewUseCase = Injection.init().provideReview()
    let presenter = ReviewListPresenter(reviewUseCase: reviewUseCase)
    presenter.movieId = movieId
    if let firstPageReviews {
      presenter.reviewsPaginator = Paginator(
        items: firstPageReviews.items,
        currentPage: firstPageReviews.currentPage,
        hasMore: firstPageReviews.hasNextPage
      )
    }

    return ReviewListView(presenter: presenter)
  }
}

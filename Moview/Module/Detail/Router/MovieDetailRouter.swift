//
//  MovieListRouter.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Foundation
import SwiftUI

public class MovieDetailRouter {
  public func makeReviewListView(movieId: Int) -> some View {
    let reviewUseCase = Injection.init().provideReview()
    let presenter = ReviewListPresenter(reviewUseCase: reviewUseCase)
    presenter.movieId = movieId

    return ReviewListView(presenter: presenter)
  }
}

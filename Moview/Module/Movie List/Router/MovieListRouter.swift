//
//  Router.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import SwiftUI

public class MovieListRouter {
  public func makeDetailView(movie: MovieModel) -> some View {
    let detailUseCase = Injection.init().provideDetail()
    let castUseCase = Injection.init().provideCast()

    let presenter = MovieDetailPresenter(detailUseCase: detailUseCase, castUseCase: castUseCase)

    return MovieDetailView(
      presenter: presenter,
      movie: movie
    )
  }
}

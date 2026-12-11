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
    let injection = Injection.init()
    let detailUseCase = injection.provideDetail()
    let castUseCase = injection.provideCast()
    let videoUseCase = injection.provideVideo()

    let presenter = MovieDetailPresenter(
      detailUseCase: detailUseCase,
      castUseCase: castUseCase,
      videoUseCase: videoUseCase
    )

    return MovieDetailView(
      presenter: presenter,
      movie: movie
    )
  }
}

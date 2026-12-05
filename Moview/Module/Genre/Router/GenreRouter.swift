//
//  Router.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import SwiftUI

public class GenreRouter {
  public func makeMovieListView(genre: GenreModel) -> some View {
    let discoverUseCase = Injection.init().provideDiscover()

    let presenter = MovieListPresenter(discoverUseCase: discoverUseCase)
    presenter.genre = genre

    return MovieListView(presenter: presenter)
  }
}

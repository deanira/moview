//
//  MovieRepositoryProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine

public protocol MovieRepositoryProtocol {
  func getDiscover(genre: Int?, page: Int) -> AnyPublisher<MoviePageModel, Error>
}

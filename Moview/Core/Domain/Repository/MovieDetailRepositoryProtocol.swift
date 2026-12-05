//
//  MovieDetailRepositoryProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine

protocol MovieDetailRepositoryProtocol {
  func getDetail(id: Int) -> AnyPublisher<MovieDetailModel, Error>
}

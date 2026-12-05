//
//  CastRepositoryProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine

public protocol CastRepositoryProtocol {
  func getCast(movieId: Int) -> AnyPublisher<[CastModel], Error>
}

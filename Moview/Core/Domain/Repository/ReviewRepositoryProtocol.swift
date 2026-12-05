//
//  ReviewRepositoryProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Combine

public protocol ReviewRepositoryProtocol {
  func getReviews(movieId: Int, page: Int) -> AnyPublisher<ReviewPageModel, Error>
}

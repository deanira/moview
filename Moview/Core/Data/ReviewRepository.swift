//
//  ReviewRepositoryProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Combine
import Foundation

final class ReviewRepository: NSObject {
  typealias ReviewInstance = (ReviewDataSource) -> ReviewRepository

  fileprivate let remote: ReviewDataSource

  private init(remote: ReviewDataSource) {
    self.remote = remote
  }

  static let sharedInstance: ReviewInstance = { remote in
    return ReviewRepository(remote: remote)
  }
}

extension ReviewRepository: ReviewRepositoryProtocol {
  func getReviews(movieId: Int, page: Int) -> AnyPublisher<ReviewPageModel, Error> {
    return self.remote.getReviews(movieId: movieId, page: page)
      .map { $0.toDomain() }
      .eraseToAnyPublisher()
  }
}

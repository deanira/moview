//
//  ReviewUseCase.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Combine

public protocol ReviewUseCase {
  func getReviews(movieId: Int, page: Int) async throws -> Page<ReviewModel>
}

public class ReviewInteractor: ReviewUseCase {
  private let repository: ReviewRepositoryProtocol

  public required init(repository: ReviewRepositoryProtocol) {
    self.repository = repository
  }

  public func getReviews(movieId: Int, page: Int) async throws -> Page<ReviewModel> {
    return try await repository.getReviews(movieId: movieId, page: page)
  }
}

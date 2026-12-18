//
//  DiscoverUseCase.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import Combine

public protocol DiscoverUseCase {
  func getDiscover(genre: Int?, page: Int) async throws -> Page<MovieModel>
}

public class DiscoverInteractor: DiscoverUseCase {
  private let repository: MovieRepositoryProtocol

  public required init(repository: MovieRepositoryProtocol) {
    self.repository = repository
  }

  public func getDiscover(genre: Int?, page: Int) async throws -> Page<MovieModel> {
    return try await repository.getDiscover(genre: genre, page: page)
  }
}

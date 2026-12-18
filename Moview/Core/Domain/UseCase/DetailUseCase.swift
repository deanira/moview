//
//  DetailUseCase.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import Combine

public protocol DetailUseCase {
  func getDetail(id: Int) async throws -> MovieDetailModel
}

class DetailInteractor: DetailUseCase {
  private let repository: MovieDetailRepositoryProtocol

  required init(repository: MovieDetailRepositoryProtocol) {
    self.repository = repository
  }

  func getDetail(id: Int) async throws -> MovieDetailModel {
    return try await repository.getDetail(id: id)
  }
}

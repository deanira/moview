//
//  DetailUseCase.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import Combine

public protocol DetailUseCase {
  func getDetail(id: Int) -> AnyPublisher<MovieDetailModel, Error>
}

class DetailInteractor: DetailUseCase {
  private let repository: MovieDetailRepositoryProtocol

  required init(repository: MovieDetailRepositoryProtocol) {
    self.repository = repository
  }

  func getDetail(id: Int) -> AnyPublisher<MovieDetailModel, Error> {
    return repository.getDetail(id: id)
  }
}

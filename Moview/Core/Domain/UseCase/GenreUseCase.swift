//
//  GenreUseCase.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import Combine

public protocol GenreUseCase {
  func getGenre() -> AnyPublisher<[GenreModel], Error>
}

public class GenreInteractor: GenreUseCase {
  private let repository: GenreRepositoryProtocol

  public required init(repository: GenreRepositoryProtocol) {
    self.repository = repository
  }

  public func getGenre() -> AnyPublisher<[GenreModel], Error> {
    return repository.getGenre()
  }
}

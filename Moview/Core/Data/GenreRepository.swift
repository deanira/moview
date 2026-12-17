//
//  GenreRepository.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine
import Foundation

public final class GenreRepository: NSObject {
  public typealias GenreInstance = (GenreDataSource) -> GenreRepository

  fileprivate let remote: GenreDataSource

  private init(remote: GenreDataSource) {
    self.remote = remote
  }

  public static let sharedInstance: GenreInstance = { remoteRepo in
    return GenreRepository(remote: remoteRepo)
  }
}

extension GenreRepository: GenreRepositoryProtocol {
  public func getGenre() async throws -> [GenreModel] {
    let responses = try await remote.getGenre()
    return GenreMapper.mapGenreResponsesToDomains(input: responses)
  }
}

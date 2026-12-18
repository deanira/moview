//
//  MovieRepository.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine
import Foundation

public final class MovieRepository: NSObject {
  public typealias MovieInstance = (MovieDataSource) -> MovieRepository

  fileprivate let remote: MovieDataSource

  private init(remote: MovieDataSource) {
    self.remote = remote
  }

  public static let sharedInstance: MovieInstance = { remote in
    return MovieRepository(remote: remote)
  }
}

extension MovieRepository: MovieRepositoryProtocol {
  public func getDiscover(genre: Int?, page: Int) async throws -> Page<MovieModel> {
    let response = try await self.remote.getDiscover(genre: genre, page: page)
    return response.toDomain { $0.toDomain() }
  }
}

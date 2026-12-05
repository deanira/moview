//
//  CastRepository.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine
import Foundation

public final class CastRepository: NSObject {
  public typealias CastInstance = (CastDataSource) -> CastRepository

  fileprivate let remote: CastDataSource

  private init(remote: CastDataSource) {
    self.remote = remote
  }

  public static let sharedInstance: CastInstance = { remoteRepo in
    return CastRepository(remote: remoteRepo)
  }
}

extension CastRepository: CastRepositoryProtocol {
  public func getCast(movieId: Int) -> AnyPublisher<[CastModel], Error> {
    return self.remote.getCast(movieId: movieId)
      .map { CastMapper.mapCastResponsesToDomains(input: $0) }
      .eraseToAnyPublisher()
  }
}

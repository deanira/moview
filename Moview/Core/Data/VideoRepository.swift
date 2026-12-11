//
//  ReviewRepositoryProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Combine
import Foundation

final class VideoRepository: NSObject {
  typealias VideoInstance = (VideoDataSource) -> VideoRepository

  fileprivate let remote: VideoDataSource

  private init(remote: VideoDataSource) {
    self.remote = remote
  }

  static let sharedInstance: VideoInstance = { remote in
    return VideoRepository(remote: remote)
  }
}

extension VideoRepository: VideoRepositoryProtocol {
  func getVideos(movieId: Int) -> AnyPublisher<[VideoModel], Error> {
    return self.remote.getVideos(movieId: movieId)
      .map { $0.results.map { $0.toDomain() } }
      .eraseToAnyPublisher()
  }
}

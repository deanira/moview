//
//  ReviewUseCase.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Combine

public protocol VideoUseCase {
  func getVideos(movieId: Int) -> AnyPublisher<[VideoModel], Error>
}

public class VideoInteractor: VideoUseCase {
  private let repository: VideoRepositoryProtocol

  public required init(repository: VideoRepositoryProtocol) {
    self.repository = repository
  }

  public func getVideos(movieId: Int) -> AnyPublisher<[VideoModel], Error> {
    return repository.getVideos(movieId: movieId)
  }
}

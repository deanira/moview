//
//  ReviewRepositoryProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Combine

public protocol VideoRepositoryProtocol {
  func getVideos(movieId: Int) -> AnyPublisher<[VideoModel], Error>
}

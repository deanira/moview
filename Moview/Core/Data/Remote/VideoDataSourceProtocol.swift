//
//  VideoDataSourceProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Alamofire
import Combine
import Foundation

protocol VideoDataSourceProtocol: AnyObject {
  func getVideos(movieId: Int) -> AnyPublisher<VideoResponse, Error>
}

final class VideoDataSource: NSObject {
  private let session: Session

  init(session: Session = Session.default) {
    self.session = session
  }

  static let shared = VideoDataSource()
}

extension VideoDataSource: VideoDataSourceProtocol {
  func getVideos(movieId: Int) -> AnyPublisher<VideoResponse, Error> {
    return Future<VideoResponse, Error> { completion in
      guard var urlComponent = URLComponents(string: Endpoints.Get.videos(movieId: movieId).url)
              else {
        completion(.failure(URLError(.badURL)))
        return
      }

      urlComponent.queryItems = [
        URLQueryItem(name: "api_key", value: API.apiKey)
      ]

      guard let url = urlComponent.url else {
        completion(.failure(URLError(.badURL)))
        return
      }

      AF.request(url)
        .validate()
        .responseDecodable(of: VideoResponse.self) { response in
          switch response.result {
          case .success(let response):
            completion(.success(response))
          case .failure(let error):
            if error.isResponseSerializationError {
              completion(.failure(DataError.decoderError()))
            } else {
              completion(.failure(
                NetworkError.requestFail(with: error.responseCode ?? -1))
              )
            }
          }
        }
    }.eraseToAnyPublisher()
  }
}

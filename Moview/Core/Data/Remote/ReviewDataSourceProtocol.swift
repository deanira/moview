//
//  ReviewDataSourceProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Alamofire
import Combine
import Foundation

protocol ReviewDataSourceProtocol: AnyObject {
  func getReviews(movieId: Int, page: Int) -> AnyPublisher<ReviewResponse, Error>
}

final class ReviewDataSource: NSObject {
  private let session: Session

  init(session: Session = Session.default) {
    self.session = session
  }
  
  static let shared = ReviewDataSource()
}

extension ReviewDataSource: ReviewDataSourceProtocol {
  func getReviews(movieId: Int, page: Int) -> AnyPublisher<ReviewResponse, Error> {
    return Future<ReviewResponse, Error> { completion in
      guard var urlComponent = URLComponents(string: Endpoints.Get.reviews(movieId: movieId).url)
              else {
        completion(.failure(URLError(.badURL)))
        return
      }

      urlComponent.queryItems = [
        URLQueryItem(name: "api_key", value: API.apiKey),
        URLQueryItem(name: "language", value: "en-US"),
        URLQueryItem(name: "page", value: String(page))
      ]

      guard let url = urlComponent.url else {
        completion(.failure(URLError(.badURL)))
        return
      }

      AF.request(url)
        .validate()
        .responseDecodable(of: ReviewResponse.self) { response in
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

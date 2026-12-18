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
  func getReviews(movieId: Int, page: Int) async throws -> PageDTO<Review>
}

final class ReviewDataSource: NSObject {
  private let session: Session

  init(session: Session = Session.default) {
    self.session = session
  }

  static let shared = ReviewDataSource()
}

extension ReviewDataSource: ReviewDataSourceProtocol {
  func getReviews(movieId: Int, page: Int) async throws -> PageDTO<Review> {
    guard var urlComponents = URLComponents(string: Endpoints.Get.reviews(movieId: movieId).url) else {
      throw URLError(.badURL)
    }

    urlComponents.queryItems = [
      URLQueryItem(name: "api_key", value: API.apiKey),
      URLQueryItem(name: "language", value: "en-US"),
      URLQueryItem(name: "page", value: String(page))
    ]

    guard let url = urlComponents.url else {
      throw URLError(.badURL)
    }

    return try await session
      .request(url)
      .validate()
      .serializingDecodable(PageDTO<Review>.self, automaticallyCancelling: true)
      .value
  }
}

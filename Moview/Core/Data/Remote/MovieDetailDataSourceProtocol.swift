//
//  MovieDetailDataSourceProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Alamofire
import Foundation

protocol MovieDetailDataSourceProtocol: AnyObject {
  func getDetail(id: Int) async throws -> MovieDetailResponse
}

final class MovieDetailDataSource: NSObject {
  private let session: Session

  init(session: Session = Session.default) {
    self.session = session
  }

  static let shared = MovieDetailDataSource()
}

extension MovieDetailDataSource: MovieDetailDataSourceProtocol {
  func getDetail(id: Int) async throws -> MovieDetailResponse {
    guard var urlComponents = URLComponents(string: Endpoints.Get.detail(movieId: id).url) else {
      throw URLError(.badURL)
    }

    urlComponents.queryItems = [
      URLQueryItem(name: "append_to_response", value: "videos,reviews,credits"),
      URLQueryItem(name: "api_key", value: API.apiKey)
    ]

    guard let url = urlComponents.url else {
      throw URLError(.badURL)
    }

    return try await session
      .request(url)
      .validate()
      .serializingDecodable(MovieDetailResponse.self, automaticallyCancelling: true)
      .value
  }
}

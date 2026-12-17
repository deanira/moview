//
//  MovieDataSourceProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import Alamofire
import Combine

public protocol MovieDataSourceProtocol: AnyObject {
  func getDiscover(genre: Int?, page: Int) async throws -> MovieResponse
}

public final class MovieDataSource: NSObject {
  private let session: Session

  init(session: Session = Session.default) {
    self.session = session
  }

  public static let shared = MovieDataSource()
}

extension MovieDataSource: MovieDataSourceProtocol {
  public func getDiscover(genre: Int?, page: Int) async throws -> MovieResponse {
    guard var urlComponents = URLComponents(string: Endpoints.Get.discover.url) else {
      throw URLError(.badURL)
    }

    urlComponents.queryItems = [
      URLQueryItem(name: "api_key", value: API.apiKey),
      URLQueryItem(name: "page", value: String(page))
    ]

    if let genre = genre {
      urlComponents.queryItems?.append(URLQueryItem(name: "with_genres", value: String(genre)))
    }

    guard let url = urlComponents.url else {
      throw URLError(.badURL)
    }

    return try await session
      .request(url)
      .validate()
      .serializingDecodable(MovieResponse.self, automaticallyCancelling: true)
      .value
  }
}

//
//  GenreDataSourceProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import Combine
import Alamofire

public protocol GenreDataSourceProtocol: AnyObject {
  func getGenre() async throws -> GenreResponse
}

public final class GenreDataSource: NSObject {
  private let session: Session

  init(session: Session = Session.default) {
    self.session = session
  }

  public static let shared = GenreDataSource()
}

extension GenreDataSource: GenreDataSourceProtocol {
  public func getGenre() async throws -> GenreResponse {
    guard var urlComponents = URLComponents(string: Endpoints.Get.genre.url) else {
      throw URLError(.badURL)
    }

    urlComponents.queryItems = [
      URLQueryItem(name: "api_key", value: API.apiKey)
    ]

    guard let url = urlComponents.url else {
      throw URLError(.badURL)
    }

    return try await session
      .request(url)
      .validate()
      .serializingDecodable(GenreResponse.self, automaticallyCancelling: true)
      .value
  }
}

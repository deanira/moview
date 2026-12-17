//
//  CastDataSourceProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation
import Alamofire

public protocol CastDataSourceProtocol: AnyObject {
  func getCast(movieId: Int) async throws -> CastResponse
}

public final class CastDataSource: NSObject {
  private let session: Session

  init(session: Session = Session.default) {
    self.session = session
  }

  public static let shared = CastDataSource()
}

extension CastDataSource: CastDataSourceProtocol {
  public func getCast(movieId: Int) async throws -> CastResponse {
    guard var urlComponents = URLComponents(string: Endpoints.Get.cast(movieId: movieId).url) else {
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
      .serializingDecodable(CastResponse.self, automaticallyCancelling: true)
      .value
  }
}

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
  func getDiscover(genre: Int?, page: Int) -> AnyPublisher<MovieResponse, Error>
}

public final class MovieDataSource: NSObject {
  public static let shared = MovieDataSource()
}

extension MovieDataSource: MovieDataSourceProtocol {
  public func getDiscover(genre: Int?, page: Int) -> AnyPublisher<MovieResponse, Error> {
    return Future<MovieResponse, Error> { completion in
      if var urlComponent = URLComponents(string: Endpoints.Get.discover.url) {
        urlComponent.queryItems = [
          URLQueryItem(name: "api_key", value: API.apiKey),
          URLQueryItem(name: "page", value: String(page))
        ]

        if let genre = genre {
          urlComponent.queryItems?.append(URLQueryItem(name: "with_genres", value: String(genre)))
        }

        if let url = urlComponent.url {
          let decoder = JSONDecoder()
          decoder.dateDecodingStrategy = .formatted(DateFormatter.yyyyMMdd)

          AF.request(url)
            .validate()
            .responseDecodable(of: MovieResponse.self, decoder: decoder) { response in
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
        }
      }
    }.eraseToAnyPublisher()
  }
}

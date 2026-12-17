//
//  API.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

// swiftlint:disable line_length
public struct API {
  static let baseUrl = "https://api.themoviedb.org/3"
  public static var apiKey: String {
    guard let filePath = Bundle.main.path(forResource: "TMDB-Info", ofType: "plist") else {
      fatalError("Couldn't find file 'TMDB-Info.plist'.")
    }

    let plist = NSDictionary(contentsOfFile: filePath)
    guard let value = plist?.object(forKey: "API_KEY") as? String else {
      fatalError("Couldn't find key 'API_KEY' in 'TMDB-Info.plist'.")
    }

    if value.starts(with: "_") {
      fatalError("Register for a TMDB developer account and get an API key at https://developers.themoviedb.org/3/getting-started/introduction.")
    }

    return value
  }
}

protocol Endpoint {
  var url: String { get }
}

public enum Endpoints {
  public enum Get: Endpoint {
    case discover
    case detail(movieId: Int)
    case cast(movieId: Int)
    case search
    case genre
    case reviews(movieId: Int)
    case videos(movieId: Int)

    public var url: String {
      switch self {
      case .discover: return "\(API.baseUrl)/discover/movie"
      case .detail(let movieId): return "\(API.baseUrl)/movie/\(movieId)"
      case .cast(let movieId): return "\(API.baseUrl)/movie/\(movieId)/credits"
      case .search: return "\(API.baseUrl)/search/movie"
      case .genre: return "\(API.baseUrl)/genre/movie/list"
      case .reviews(let movieId): return "\(API.baseUrl)/movie/\(movieId)/reviews"
      case .videos(let movieId): return "\(API.baseUrl)/movie/\(movieId)/videos"
      }
    }
  }
}
// swiftlint:enable line_length

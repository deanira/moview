//
//  MovieResponse.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public nonisolated struct MovieResponse: Codable, Sendable {
  let page: Int?
  let results: [Movie]?
  let totalPages: Int?

  private enum CodingKeys: String, CodingKey {
    case page, results
    case totalPages = "total_pages"
  }
}

public nonisolated struct Movie: Codable, Sendable {
  let id: Int?
  let posterPath, backdropPath: String?
  let isAdultRated: Bool?
  let overview: String?
  let releaseDate: Date?
  let title: String?
  let language: String?
  let voteAverage: Double?

  private enum CodingKeys: String, CodingKey {
    case id, overview, title
    case posterPath = "poster_path"
    case backdropPath = "backdrop_path"
    case isAdultRated = "adult"
    case releaseDate = "release_date"
    case language = "original_language"
    case voteAverage = "vote_average"
  }

  public init(from decoder: Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)

    id = try container.decode(Int.self, forKey: .id)
    posterPath = try? container.decode(String.self, forKey: .posterPath)
    backdropPath = try? container.decode(String.self, forKey: .backdropPath)
    isAdultRated = try container.decode(Bool.self, forKey: .isAdultRated)
    overview = try container.decode(String.self, forKey: .overview)
    releaseDate = try? container.decode(Date.self, forKey: .releaseDate)
    title = try container.decode(String.self, forKey: .title)
    language = try container.decode(String.self, forKey: .language)
    voteAverage = try container.decode(Double.self, forKey: .voteAverage)
  }
}

extension MovieResponse {
  static func fake() -> Self {
    return MovieResponse(page: 1, results: [], totalPages: 1)
  }
}

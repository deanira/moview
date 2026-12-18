//
//  MovieDetail.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public nonisolated struct MovieDetailResponse: Decodable, Sendable {
  public let id: Int
  public let runtime: Int?
  public let genres: [MovieGenre]?
  public let productionCompanies: [MovieProductionCompany]?
  public let tagline: String?
  public let status: String?
  public let videos: [Video]?
  public let reviews: [Review]?
  public let cast: [Cast]?

  private enum CodingKeys: String, CodingKey {
    case id, runtime, genres, tagline, status, videos, reviews, credits
    case productionCompanies = "production_companies"
  }

  public init(from decoder: Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)

    id = try container.decode(Int.self, forKey: .id)
    runtime = try container.decodeIfPresent(Int.self, forKey: .runtime)
    genres = try container.decodeIfPresent([MovieGenre].self, forKey: .genres)
    productionCompanies = try container.decodeIfPresent([MovieProductionCompany].self, forKey: .productionCompanies)
    tagline = try container.decodeIfPresent(String.self, forKey: .tagline)
    status = try container.decodeIfPresent(String.self, forKey: .status)

    // Unwrap { "results": [...] } -> [...]
    videos = try container.decodeIfPresent(VideoResponse.self, forKey: .videos)?.results
    reviews = try container.decodeIfPresent(ReviewResponse.self, forKey: .reviews)?.results

    // Unwrap { "cast": [...], "crew": [...] } -> cast only
    cast = try container.decodeIfPresent(CastResponse.self, forKey: .credits)?.cast
  }
}

public nonisolated struct MovieGenre: Codable, Sendable {
  public let id: Int
  public let name: String
}

public nonisolated struct MovieProductionCompany: Codable, Sendable {
  public let id: Int
  public let name: String
}

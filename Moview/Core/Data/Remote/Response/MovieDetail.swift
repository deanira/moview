//
//  MovieDetail.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public nonisolated struct MovieDetail: Codable, Sendable {
  public let id: Int
  public let runtime: Int?
  public let genres: [MovieGenre]?
  public let productionCompanies: [MovieProductionCompany]?
  public let tagline: String?
  public let status: String?

  private enum CodingKeys: String, CodingKey {
    case id, runtime, genres, tagline, status
    case productionCompanies = "production_companies"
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

extension MovieDetail {
  static func fake() -> Self {
    return MovieDetail(id: 1, runtime: 0, genres: [
      MovieGenre(id: 1, name: "Action")
    ], productionCompanies: [
      MovieProductionCompany(id: 1, name: "Movie House")
    ], tagline: "Beyond lorem ipsum!", status: "released")
  }
}

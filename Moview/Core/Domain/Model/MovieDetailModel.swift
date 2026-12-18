//
//  MovieDetailModel.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public struct MovieDetailModel {
  public let id: Int
  public let runtime: Int?
  public let genres: [MovieGenre]?
  public let productionCompanies: [MovieProductionCompany]?
  public let tagline: String?
  public let status: String?
  public let videos: [VideoModel]?
  public let reviews: Page<ReviewModel>?
  public let cast: [CastModel]?

  public var runtimeFormatted: String {
    return "\(runtime ?? 0) minutes"
  }

  public var genreText: String? {
    guard let movieGenres = self.genres else {
      return ""
    }

    return movieGenres
      .prefix(3)
      .map { $0.name }
      .joined(separator: ", ")
  }

  public var productionCompanyText: String? {
    guard let productionCompany = self.productionCompanies else {
      return ""
    }

    return productionCompany
      .map { $0.name }
      .joined(separator: ", ")
  }
}

extension MovieDetailModel {
  var bestTrailerKey: String? {
    let youtube = self.videos?.filter { $0.site == "YouTube" }
    return (youtube?.first { $0.type == "Trailer" && $0.official }
            ?? youtube?.first { $0.type == "Trailer" }
            ?? youtube?.first { $0.type == "Teaser" })?.key
  }
}

//
//  CastModel.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public struct CastModel {
  public let id: Int
  public let departement: String
  public let name: String
  public let profilePath: String?
  public let character: String

  public var profileUrl: URL? {
    return TMDBImage.url(path: profilePath ?? "", size: .w185)
  }

  public var characterAs: String {
    return "as \(character.isEmpty ? "-" : character)"
  }
}

extension CastModel {
  public static func fake() -> Self {
    return CastModel(
      id: 1190668,
      departement: "Acting",
      name: "Timothée Chalamet",
      profilePath: "/8jNFfNmqHVqLHnGnxgu7y8xgRIa.jpg",
      character: "Paul Atreides"
    )
  }
}

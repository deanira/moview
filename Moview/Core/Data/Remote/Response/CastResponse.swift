//
//  CastResponse.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public nonisolated struct CastResponse: Codable, Sendable {
  public let cast: [Cast]
}

public nonisolated struct Cast: Codable, Sendable {
  public let id: Int
  public let departement: String
  public let name: String
  public let profilePath: String?
  public let character: String

  private enum CodingKeys: String, CodingKey {
    case id, name, character
    case departement = "known_for_department"
    case profilePath = "profile_path"
  }
}

extension CastResponse {
  static func fake() -> Self {
    return CastResponse(cast: [
      Cast(id: 1, departement: "Acting", name: "A", profilePath: nil, character: "B"),
      Cast(id: 1, departement: "Acting", name: "C", profilePath: nil, character: "D")
    ])
  }
}

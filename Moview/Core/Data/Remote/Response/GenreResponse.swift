//
//  GenreResponse.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public nonisolated struct GenreResponse: Codable, Sendable {
  let genres: [Genre]
}

public nonisolated struct Genre: Codable, Sendable {
  let id: Int
  let name: String
}

extension GenreResponse {
  static func fake() -> Self {
    return GenreResponse(genres: [
      Genre(id: 1, name: "Action"),
      Genre(id: 2, name: "Adventure")
    ])
  }
}

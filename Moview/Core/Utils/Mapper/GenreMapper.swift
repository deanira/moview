//
//  GenreMapper.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public final class GenreMapper {
  public static func mapGenreResponsesToDomains(input genreResponse: GenreResponse) -> [GenreModel] {
    return genreResponse.genres
      .map { result in
        return GenreModel(id: result.id, name: result.name)
      }
  }
}

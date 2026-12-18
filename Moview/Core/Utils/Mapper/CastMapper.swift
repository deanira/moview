//
//  CastMapper.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public final class CastMapper {
  public static func mapCastResponsesToDomains(input castResponse: CastResponse) -> [CastModel] {
    return castResponse.cast
      .filter { $0.departement == "Acting" }
      .prefix(10)
      .map { result in
        return CastModel(
          id: result.id,
          departement: result.departement,
          name: result.name,
          profilePath: result.profilePath,
          character: result.character
        )
      }
  }
}

extension Cast {
  func toDomain() -> CastModel? {
    guard self.departement == "Acting" else { return nil }
    return CastModel(
      id: self.id,
      departement: self.departement,
      name: self.name,
      profilePath: self.profilePath,
      character: self.character
    )
  }
}

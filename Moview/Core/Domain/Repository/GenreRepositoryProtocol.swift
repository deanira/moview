//
//  GenreRepositoryProtocol.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine

public protocol GenreRepositoryProtocol {
  func getGenre() async throws -> [GenreModel]
}

//
//  MovieMapper.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

extension Movie {
  func toDomain() -> MovieModel {
    MovieModel(
      id: id ?? 0,
      posterPath: posterPath ?? "",
      backdropPath: backdropPath ?? "",
      isAdultRated: isAdultRated ?? false,
      overview: overview ?? "",
      releaseDate: releaseDate ?? Date(timeIntervalSince1970: 0),
      title: title ?? "",
      language: language ?? "",
      voteAverage: voteAverage ?? 0
    )
  }
}

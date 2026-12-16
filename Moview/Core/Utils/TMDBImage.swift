//
//  TMDBImage.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Foundation

public nonisolated enum TMDBImage {
  public static let baseURL = "https://image.tmdb.org/t/p/"

  public enum Size: String {
    case w92, w154, w185, w342, w500, w780, w1280
    case original
  }

  public static func url(path: String, size: Size) -> URL? {
    URL(string: baseURL + size.rawValue + path)
  }
}

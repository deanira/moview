//
//  VideoModel.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 11/12/26.
//

public struct VideoModel: Sendable {
  let name: String
  let key: String
  let site: String
  let type: String
  let official: Bool
}

extension Array where Element == VideoModel {
  var bestTrailerKey: String? {
    let youtube = filter { $0.site == "YouTube" }
    return (youtube.first { $0.type == "Trailer" && $0.official }
            ?? youtube.first { $0.type == "Trailer" }
            ?? youtube.first { $0.type == "Teaser" })?.key
  }
}

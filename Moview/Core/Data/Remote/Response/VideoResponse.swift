//
//  VideoResponse.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 11/12/26.
//

nonisolated struct VideoResponse: Codable, Sendable {
  let results: [Video]
}

nonisolated struct Video: Codable, Sendable {
  let name: String?
  let key: String?
  let site: String?
  let type: String?
  let official: Bool?
}

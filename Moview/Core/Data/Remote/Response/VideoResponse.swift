//
//  VideoResponse.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 11/12/26.
//

public nonisolated struct VideoResponse: Codable, Sendable {
  let results: [Video]
}

public nonisolated struct Video: Codable, Sendable {
  let name: String?
  let key: String?
  let site: String?
  let type: String?
  let official: Bool?
}

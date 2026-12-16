//
//  ReviewModel.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Foundation

public struct ReviewPageModel: Sendable {
  public let reviews: [ReviewModel]
  public let page: Int
  public let totalPages: Int
  public var hasNextPage: Bool { page < totalPages }
}

public nonisolated struct ReviewModel: Identifiable, Hashable, Sendable {
  public let id: String
  public let author: String
  public let authorDetails: ReviewAuthorModel
  public let content: String
  public let createdAt: Date?
  public let updatedAt: Date?
  public let url: URL?

  public init(
    id: String,
    author: String,
    authorDetails: ReviewAuthorModel,
    content: String,
    createdAt: Date?,
    updatedAt: Date?,
    url: URL?
  ) {
    self.id = id
    self.author = author
    self.authorDetails = authorDetails
    self.content = content
    self.createdAt = createdAt
    self.updatedAt = updatedAt
    self.url = url
  }
}

public nonisolated struct ReviewAuthorModel: Hashable, Sendable {
  public let name: String
  public let username: String
  public let avatarURL: URL?
  public let rating: Double?

  public init(name: String, username: String, avatarURL: URL?, rating: Double?) {
    self.name = name
    self.username = username
    self.avatarURL = avatarURL
    self.rating = rating
  }
}

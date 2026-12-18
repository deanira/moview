//
//  ReviewResponse.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Foundation

public nonisolated struct Review: Codable, Sendable, Identifiable, Hashable {
  public let reviewID: String?
  public let author: String?
  public let authorDetails: AuthorDetails?
  public let content: String?
  public let createdAt: String?
  public let updatedAt: String?
  public let url: String?

  // for identifiable
  public var id: String {
    reviewID ?? url ?? "\(author ?? "unknown")-\(createdAt ?? "")"
  }

  enum CodingKeys: String, CodingKey {
    case author, content, url
    case reviewID = "id"
    case authorDetails = "author_details"
    case createdAt = "created_at"
    case updatedAt = "updated_at"
  }
}

public nonisolated struct AuthorDetails: Codable, Sendable, Hashable {
  public let name: String?
  public let username: String?
  public let avatarPath: String?
  public let rating: Double?

  enum CodingKeys: String, CodingKey {
    case name, username, rating
    case avatarPath = "avatar_path"
  }
}

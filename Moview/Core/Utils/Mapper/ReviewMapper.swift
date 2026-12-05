//
//  ReviewMapper.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Foundation

extension ReviewResponse {
  func toDomain() -> ReviewPageModel {
    ReviewPageModel(
      reviews: (results ?? []).map { $0.toDomain() },
      page: page ?? 1,
      totalPages: totalPages ?? 1
    )
  }
}

extension Review {
  func toDomain() -> ReviewModel {
    ReviewModel(
      id: id,
      author: author ?? authorDetails?.username ?? "Anonymous",
      authorDetails: authorDetails?.toDomain() ?? ReviewAuthorModel(
        name: "",
        username: "",
        avatarURL: nil,
        rating: nil
      ),
      content: content ?? "",
      createdAt: createdAt.flatMap(Self.parseDate),
      updatedAt: updatedAt.flatMap(Self.parseDate),
      url: url.flatMap(URL.init(string:))
    )
  }

  private static func parseDate(_ string: String) -> Date? {
    ISO8601DateFormatter().date(from: string)
  }
}

extension AuthorDetails {
  func toDomain() -> ReviewAuthorModel {
    ReviewAuthorModel(
      name: name?.isEmpty == false ? name! : (username ?? ""),
      username: username ?? "",
      avatarURL: Self.makeAvatarURL(avatarPath),
      rating: rating
    )
  }

  private static func makeAvatarURL(_ path: String?) -> URL? {
    guard var path, !path.isEmpty else { return nil }
    if path.hasPrefix("/http") { path.removeFirst() } // for gravatar case
    if path.hasPrefix("http") { return URL(string: path) }
    return TMDBImage.url(path: path, size: .w185)
  }
}

//
//  PageDTO.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 18/12/26.
//

public nonisolated struct PageDTO<T: Decodable & Sendable>: Decodable, Sendable {
  let page: Int
  let results: [T]
  let totalPages: Int
  let totalResults: Int

  private enum CodingKeys: String, CodingKey {
    case page, results
    case totalPages = "total_pages"
    case totalResults = "total_results"
  }

  func toDomain<U: Sendable>(_ transform: (T) -> U) -> Page<U> {
    Page(
      items: results.map(transform),
      currentPage: page,
      totalPages: totalPages,
      totalItems: totalResults
    )
  }
}

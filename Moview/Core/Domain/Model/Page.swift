//
//  Page.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 18/12/26.
//

public nonisolated struct Page<Item: Sendable>: Sendable {
  public let items: [Item]
  public let currentPage: Int
  public let totalPages: Int
  public let totalItems: Int

  public var hasNextPage: Bool { currentPage < totalPages }
  public var nextPage: Int? { hasNextPage ? currentPage + 1 : nil }

  public init(items: [Item], currentPage: Int, totalPages: Int, totalItems: Int) {
    self.items = items
    self.currentPage = currentPage
    self.totalPages = totalPages
    self.totalItems = totalItems
  }

  // this function is unused
  public func map<U: Sendable>(_ transform: (Item) -> U) -> Page<U> {
    Page<U>(
      items: items.map(transform),
      currentPage: currentPage,
      totalPages: totalPages,
      totalItems: totalItems
    )
  }
}

extension Page: Equatable where Item: Equatable {}

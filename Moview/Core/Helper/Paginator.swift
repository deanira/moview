//
//  Paginator.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 16/12/26.
//

struct Paginator<Item: Identifiable & Sendable> {
  var items: [Item]
  var currentPage: Int?
  var hasMore: Bool

  var nextPage: Int? { if let currentPage { currentPage + 1 } else { nil } }

  init(
    items: [Item] = [],
    currentPage: Int? = 0,
    hasMore: Bool = false
  ) {
    self.items = items
    self.currentPage = currentPage
    self.hasMore = hasMore
  }

  func shouldLoadMore(current item: Item) -> Bool {
    guard items.suffix(2).contains(where: { $0.id == item.id }) && hasMore else { return false }
    return true
  }

  func receiving(_ newItems: [Item], hasMore: Bool) -> Paginator {
    let items = items + newItems
    return Paginator(items: items, currentPage: nextPage, hasMore: hasMore)
  }
}

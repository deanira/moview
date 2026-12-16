//
//  LoadState.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 16/12/26.
//

enum DataState<T> {
  case idle
  case loading
  case loaded(T)
  case failed(Error)

  var isFailed: Bool {
    if case .failed = self {
      return true
    }
    return false
  }

  var isLoading: Bool {
    if case .loading = self {
      return true
    }
    return false
  }

  var error: Error? {
    if case .failed(let error) = self {
      return error
    }
    return nil
  }

  var result: T? {
    if case .loaded(let result) = self {
      return result
    }
    return nil
  }
}

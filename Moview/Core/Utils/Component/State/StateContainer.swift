//
//  StateContainer.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import SwiftUI

public struct StateContainer<Content: View>: View {
  let isLoading: Bool
  let isError: Bool
  let error: Error?

  let content: () -> Content
  let onRetry: () -> Void

  public init(
    isLoading: Bool,
    isError: Bool,
    error: Error?,
    content: @escaping () -> Content,
    onRetry: @escaping () -> Void
  ) {
    self.isLoading = isLoading
    self.isError = isError
    self.error = error
    self.content = content
    self.onRetry = onRetry
  }

  public var body: some View {
    if isLoading && !isError {
      LoadingState()
    } else if isError, let error {
      ErrorState(image: "State_Error", error: error, retryAction: onRetry)
    } else {
      content()
    }
  }
}

struct StateContainer_Previews: PreviewProvider {
  static var previews: some View {
    StateContainer(
      isLoading: false,
      isError: false,
      error: NetworkError.requestFail(with: 500),
      content: {
        VStack {
          Text("Hello World!")
        }
      },
      onRetry: { })

    StateContainer(
      isLoading: true,
      isError: false,
      error: NetworkError.requestFail(with: 500),
      content: {
        VStack {
          Text("Hello World!")
        }
      },
      onRetry: { })

    StateContainer(
      isLoading: false,
      isError: true,
      error: NetworkError.requestFail(with: 500),
      content: {
        VStack {
          Text("Hello World!")
        }
      },
      onRetry: { })
  }
}

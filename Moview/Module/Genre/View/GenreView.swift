//
//  GenreSelectionView.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import SwiftUI

public struct GenreView: View {
  @EnvironmentObject var presenter: GenrePresenter

  private let columns = [
    GridItem(.flexible(), spacing: 16),
    GridItem(.flexible(), spacing: 16)
  ]

  public var body: some View {
    VStack {
      StateContainer(
        isLoading: presenter.genresState.isLoading,
        isError: presenter.genresState.isFailed,
        error: presenter.genresState.error,
        content: {
          ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
              let genres = presenter.genresState.result ?? []
              ForEach(Array(genres.enumerated()), id: \.element.id) { index, genre in
                presenter.navigationLinkBuilder(genre: genre, content: {
                  GenreCell(genre: genre)
                    .staggeredAppear(index: index + 1)
                    .scrollDepthEffect()
                    .transition(.scale(scale: 0.8).combined(with: .opacity))
                })
                .buttonStyle(.plain)
              }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
          }
        }, onRetry: {
          Task { await presenter.fetchGenres() }
        })
    }
    .onAppear {
      if presenter.genresState.result == nil {
        Task { await presenter.fetchGenres() }
      }
    }
  }
}

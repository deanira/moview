//
//  PopularViewComponent.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Combine
import SwiftUI

struct MovieListView: View {
  @ObservedObject var presenter: MovieListPresenter

  var body: some View {
    VStack {
      StateContainer(
        isLoading: presenter.moviesState.isLoading && presenter.moviesPaginator.items.isEmpty,
        isError: presenter.moviesState.isFailed && presenter.moviesPaginator.items.isEmpty,
        error: presenter.moviesState.error,
        content: {
          ScrollView {
            LazyVStack {
              ForEach(presenter.moviesPaginator.items, id: \.id) { movie in
                presenter.navigationLinkBuilder(movie: movie, content: {
                  MoviePoster(movie: movie, showReleaseYear: true)
                })
                .padding(.vertical)
                .onAppear { Task { await presenter.loadMoreIfNeeded(current: movie) } }

                Divider()
              }

              footer
            }
            .padding(.horizontal)
          }
        },
        onRetry: {
          Task { await presenter.fetchMovieList() }
        })
    }
    .navigationTitle(presenter.genre?.name ?? "")
    .onAppear {
      if presenter.moviesPaginator.items.isEmpty && !presenter.moviesState.isFailed {
        Task { await presenter.fetchMovieList() }
      }
    }
  }

  @ViewBuilder
  private var footer: some View {
    if presenter.moviesState.isLoading {
      ProgressView()
        .frame(maxWidth: .infinity)
        .padding()
    } else if presenter.moviesState.isFailed, let error = presenter.moviesState.error {
      VStack(spacing: 8) {
        Text(error.localizedDescription)
          .font(.caption)
          .foregroundColor(.secondary)

        Button {
          Task { await presenter.fetchMovieList() }
        } label: {
          SecondaryButton("Try Again")
        }
      }
      .frame(maxWidth: .infinity)
      .padding()
    }
  }
}

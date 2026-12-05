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
        isLoading: .constant(presenter.isLoading && presenter.movies.isEmpty),
        isError: .constant(presenter.isError && presenter.movies.isEmpty),
        error: presenter.error,
        content: {
          ScrollView {
            LazyVStack {
              ForEach(presenter.movies, id: \.id) { movie in
                presenter.navigationLinkBuilder(movie: movie, content: {
                  MoviePoster(movie: movie, showReleaseYear: true)
                })
                .padding(.vertical)
                .onAppear { presenter.loadMoreIfNeeded(current: movie) }

                Divider()
              }

              footer
            }
            .padding(.horizontal)
          }
        },
        onRetry: {
          presenter.fetchMovieList()
        })
    }
    .navigationTitle(presenter.genre?.name ?? "")
    .onAppear {
      if presenter.movies.isEmpty && !presenter.isError {
        presenter.fetchMovieList()
      }
    }
  }

  @ViewBuilder
  private var footer: some View {
    if presenter.isLoading {
      ProgressView()
        .frame(maxWidth: .infinity)
        .padding()
    } else if presenter.isError {
      VStack(spacing: 8) {
        Text(presenter.error.localizedDescription)
          .font(.caption)
          .foregroundColor(.secondary)

        Button {
          presenter.fetchMovieList()
        } label: {
          SecondaryButton("Try Again")
        }
      }
      .frame(maxWidth: .infinity)
      .padding()
    }
  }
}

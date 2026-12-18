//
//  ReviewView.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import SwiftUI

struct ReviewListView: View {
  @ObservedObject var presenter: ReviewListPresenter

  var body: some View {
    VStack {
      StateContainer(
        isLoading: presenter.reviewsState.isLoading && presenter.reviewsPaginator.items.isEmpty,
        isError: presenter.reviewsState.isFailed && presenter.reviewsPaginator.items.isEmpty,
        error: presenter.reviewsState.error,
        content: {
          content
        },
        onRetry: {
          Task { await presenter.fetchReviews() }
        })
    }
    .navigationTitle("Reviews")
    .navigationBarTitleDisplayMode(.inline)
    .onAppear {
      if presenter.reviewsPaginator.items.isEmpty && !presenter.reviewsState.isFailed {
        Task { await presenter.fetchReviews() }
      }
    }
  }

  @ViewBuilder
  private var content: some View {
    if presenter.reviewsPaginator.items.isEmpty && !presenter.reviewsState.isLoading {
      Text("There is no review for this movie")
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    } else {
      ScrollView {
        LazyVStack {
          ForEach(presenter.reviewsPaginator.items) { review in
            presenter.navigationLinkBuilder(review: review, content: {
              ReviewRow(review: review)
            })
            .padding(.vertical)
            .onAppear { presenter.loadMoreIfNeeded(current: review) }

            Divider()
          }

          footer
        }
        .padding(.horizontal)
      }
    }
  }

  @ViewBuilder
  private var footer: some View {
    if presenter.reviewsState.isLoading {
      ProgressView()
        .frame(maxWidth: .infinity)
        .padding()
    } else if presenter.reviewsState.isFailed, let error = presenter.reviewsState.error {
      VStack(spacing: 8) {
        Text(error.localizedDescription)
          .font(.caption)
          .foregroundColor(.secondary)

        Button {
          Task { await presenter.fetchReviews() }
        } label: {
          SecondaryButton("Try Again")
        }
      }
      .frame(maxWidth: .infinity)
      .padding()
    }
  }
}

private struct ReviewRow: View {
  let review: ReviewModel

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      HStack {
        Text(review.authorDetails.name)
          .font(.headline)

        Spacer()

        if let rating = review.authorDetails.rating {
          HStack(spacing: 4) {
            Image(systemName: "star.fill")
              .foregroundColor(.yellow)
            Text(String(format: "%.1f", rating))
              .font(.subheadline.weight(.semibold))
          }
        }
      }

      if let date = review.createdAt {
        Text(date, style: .date)
          .font(.caption)
          .foregroundColor(.secondary)
      }

      Text(review.content)
        .font(.body)
        .lineLimit(4)
        .multilineTextAlignment(.leading)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .contentShape(Rectangle())
  }
}

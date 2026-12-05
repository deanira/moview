//
//  ReviewDetailView.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import SDWebImageSwiftUI
import SwiftUI

struct ReviewDetailView: View {
  @ObservedObject var presenter: ReviewDetailPresenter

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 16) {
        header

        Divider()

        Text(presenter.review.content)
          .font(.body)
          .textSelection(.enabled)

        if let url = presenter.review.url {
          Link("Read on TMDB", destination: url)
            .font(.subheadline)
        }
      }
      .padding()
    }
    .navigationTitle("Review")
    .navigationBarTitleDisplayMode(.inline)
  }

  private var header: some View {
    HStack(spacing: 12) {
      avatar

      VStack(alignment: .leading, spacing: 4) {
        Text(presenter.review.authorDetails.name)
          .font(.headline)

        Text("@\(presenter.review.authorDetails.username)")
          .font(.caption)
          .foregroundColor(.secondary)

        if let date = presenter.review.createdAt {
          Text(date, style: .date)
            .font(.caption)
            .foregroundColor(.secondary)
        }
      }

      Spacer()

      if let rating = presenter.review.authorDetails.rating {
        HStack(spacing: 4) {
          Image(systemName: "star.fill")
            .foregroundColor(.yellow)

          Text(String(format: "%.1f", rating))
            .font(.subheadline.weight(.semibold))
        }
      }
    }
  }

  private var avatar: some View {
    WebImage(url: presenter.review.authorDetails.avatarURL) { image in
      image.resizable().scaledToFill()
    } placeholder: {
      Image(systemName: "person.circle.fill")
        .resizable()
        .foregroundColor(.gray)
    }
    .frame(width: 56, height: 56)
    .clipShape(Circle())
  }
}

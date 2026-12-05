//
//  GenreCell.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import SDWebImageSwiftUI
import SwiftUI

struct GenreCell: View {
  let genre: GenreModel

  var body: some View {
    GenreStyle.color(for: genre.id)
      .overlay(
        WebImage(url: GenreStyle.backdropURL(for: genre.id)) { image in
          image
            .resizable()
            .scaledToFill()
            .grayscale(1)
            .blendMode(.multiply)
        } placeholder: {
          Color.clear
        }
      )
      .clipped()
      .overlay(
        LinearGradient(
          colors: [.clear, .black.opacity(0.35)],
          startPoint: .center,
          endPoint: .bottom
        )
      )
      .overlay(alignment: .bottomLeading) {
        Text(genre.name)
          .font(.title3.weight(.semibold))
          .foregroundColor(.white)
          .lineLimit(2)
          .minimumScaleFactor(0.8)
          .padding(14)
      }
      .frame(height: 120)
      .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
      .compositingGroup()
  }
}

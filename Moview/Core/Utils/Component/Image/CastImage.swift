//
//  CastImage.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import SwiftUI
import SDWebImageSwiftUI

public struct CastImage: View {
  var imageUrl: URL

  public init(imageUrl: URL) {
    self.imageUrl = imageUrl
  }

  public var body: some View {
    WebImage(url: imageUrl) { image in
      image
        .resizable()
        .renderingMode(.original)
        .scaledToFit()
    } placeholder: {
      Color.clear
    }
    .cornerRadius(5)
    .frame(height: 100)
  }
}

struct CastImage_Previews: PreviewProvider {
  static var previews: some View {
    CastImage(imageUrl: URL(string: "https://image.tmdb.org/t/p/w185/8jNFfNmqHVqLHnGnxgu7y8xgRIa.jpg")!)
  }
}

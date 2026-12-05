//
//  TextSubtitle.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import SwiftUI

public struct TextSubtitle: View {
  var subtitle: String

  public init(_ subtitle: String) {
    self.subtitle = subtitle
  }

  public var body: some View {
    Text(subtitle)
      .font(.system(size: 14))
      .foregroundColor(.gray)
  }
}

struct TextSubtitle_Previews: PreviewProvider {
  static var previews: some View {
    TextSubtitle("2021")
  }
}

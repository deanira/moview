//
//  TextTitle.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import SwiftUI

public struct TextTitle: View {
  var title: String

  public init(_ title: String) {
    self.title = title
  }

  public var body: some View {
    Text(title)
      .font(.system(size: 18))
      .bold()
  }
}

struct TextTitle_Previews: PreviewProvider {
  static var previews: some View {
    TextTitle("Dune")
  }
}

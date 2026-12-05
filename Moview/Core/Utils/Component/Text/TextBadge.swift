//
//  TextBadge.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import SwiftUI

public struct TextBadge: View {
  var content: String

  public init(_ content: String) {
    self.content = content
  }

  public var body: some View {
    Text(content)
      .font(.system(size: 9))
      .foregroundColor(.gray)
      .padding(2)
      .frame(maxWidth: 50)
      .overlay(
        RoundedRectangle(cornerRadius: 2)
          .stroke(Color.gray.opacity(0.5), lineWidth: 1)
      )
  }
}

struct TextBadge_Previews: PreviewProvider {
  static var previews: some View {
    TextBadge("EN")
  }
}

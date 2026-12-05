//
//  LoadingState.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import SwiftUI

public struct LoadingState: View {
  public var title: String

  public init(title: String = "LOADING") {
    self.title = title
  }

  public var body: some View {
    VStack {
      ProgressView()
        .padding(.bottom, 10)

      Text(LocalizedStringKey(title))
        .font(.callout)
        .foregroundColor(.gray)
    }
  }
}

struct LoadingState_Previews: PreviewProvider {
  static var previews: some View {
    LoadingState()
  }
}

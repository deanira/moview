//
//  CastComponent.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import SwiftUI

struct CastComponent: View {
  var cast: CastModel

  var body: some View {
    HStack(alignment: .top) {
      if let profileUrl = cast.profileUrl {
        CastImage(imageUrl: profileUrl)
          .padding(.trailing, 4)
      }

      VStack(alignment: .leading) {
        TextTitle(cast.name)
          .multilineTextAlignment(.center)
          .fixedSize(horizontal: false, vertical: true)
          .padding(.bottom, 2)

        TextSubtitle(cast.characterAs)
          .fixedSize(horizontal: false, vertical: true)
      }

      Spacer()
    }
  }
}

struct CastComponent_Previews: PreviewProvider {
  static var previews: some View {
    CastComponent(cast: CastModel.fake())
  }
}

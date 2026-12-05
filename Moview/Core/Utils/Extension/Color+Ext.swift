//
//  Color.Ext.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import SwiftUI

extension Color {
  init(hex: UInt32) {
    self.init(
      red: Double((hex >> 16) & 0xFF) / 255,
      green: Double((hex >> 8) & 0xFF) / 255,
      blue: Double(hex & 0xFF) / 255
    )
  }
}

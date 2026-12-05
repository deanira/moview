//
//  GenreStyle.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import SwiftUI

enum GenreStyle {
  static let backdropPaths: [Int: String] = [
    28: "/aqFZcr2dxSZ2UwWSo1WC6C0rwDf.jpg",
    12: "/rObL4of4eFA8yWaN9pRFo9aOVNi.jpg",
    16: "/wdjW11Tp4w9EfDBxbjyBJvDVHDA.jpg",
    35: "/zSF3Rp1n4NRwI0tn91WXBJQxnXa.jpg",
    80: "/8ZTVqvKDQ8emSGUEMjsS4yHAwrp.jpg",
    99: "/fnIcdPVaO4JAzfLhv8OVEqFK6a7.jpg",
    18: "/vOByLZRhCIIItlSlCT7bYbI9MYL.jpg",
    10751: "/g1bEboMx1a8JCg1jXeDCh24RtgW.jpg",
    14: "/4ZQoQ5OeTHI2gsKMwRhb6UStG6y.jpg",
    36: "/neeNHeXjMF5fXoCJRsOmkNGC7q.jpg",
    27: "/f1TVhqJJdxMvUsUDuKHS0ekgYkk.jpg",
    10402: "/ufSwlnECLoUbBjPrFqEQcWBzHwc.jpg",
    9648: "/qqHFLg90IUSoTmSMpKOOW5RyqN3.jpg",
    10749: "/rPHvIqO4KuVPxlfwbsnROFbCzQB.jpg",
    878: "/r08LxMJCbf1SiJIWeyH9aJmdqwC.jpg",
    10770: "/ckxSssQZ0EeD9Glsg4VJwe9DKIa.jpg",
    53: "/uCA9Uz9Iq7PxCc21S5cRrjyEn2x.jpg",
    10752: "/nfcXn5yvBejpbljQIBrTlOMQZoC.jpg",
    37: "/2oZklIzUbvZXXzIFzv7Hi68d6xf.jpg"
  ]

  static let colors: [Int: Color] = [
    28: Color(hex: 0xEE5D3B),     // Action
    12: Color(hex: 0x00BF72),     // Adventure
    16: Color(hex: 0xF75C8D),     // Animation
    35: Color(hex: 0xC9BF00),     // Comedy
    80: Color(hex: 0x4A5BCB),     // Crime
    99: Color(hex: 0x7A7A1F),     // Documentary
    18: Color(hex: 0x8E74DD),     // Drama
    10751: Color(hex: 0x00A6B5),  // Family
    14: Color(hex: 0x9B59D0),     // Fantasy
    36: Color(hex: 0xB8742E),     // History
    27: Color(hex: 0xB3262E),     // Horror
    10402: Color(hex: 0xF0508F),  // Music
    9648: Color(hex: 0x3F6FD8),   // Mystery
    10749: Color(hex: 0xE8548A),  // Romance
    878: Color(hex: 0x5E8CF0),    // Science Fiction
    10770: Color(hex: 0xD9822B),  // TV Movie
    53: Color(hex: 0x2F9E8F),     // Thriller
    10752: Color(hex: 0x6B7B3A),  // War
    37: Color(hex: 0xC76A2B)      // Western
  ]

  static func backdropURL(for genreID: Int) -> URL? {
    guard let path = backdropPaths[genreID] else { return nil }
    return TMDBImage.url(path: path, size: .w780)
  }

  static func color(for genreID: Int) -> Color {
    colors[genreID] ?? Color(hex: 0x5E8CF0)
  }
}

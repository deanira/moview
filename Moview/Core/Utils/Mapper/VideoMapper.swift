//
//  VideoMapper.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 11/12/26.
//

extension Video {
  func toDomain() -> VideoModel {
    VideoModel(
      name: self.name ?? "",
      key: self.key ?? "",
      site: self.site ?? "",
      type: self.type ?? "",
      official: self.official ?? false
    )
  }
}

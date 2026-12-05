//
//  ReviewRouter.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Foundation
import SwiftUI

public class ReviewListRouter {
  public func makeDetailView(review: ReviewModel) -> some View {
    let presenter = ReviewDetailPresenter(review: review)

    return ReviewDetailView(presenter: presenter)
  }
}

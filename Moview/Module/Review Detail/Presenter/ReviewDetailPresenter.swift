//
//  ReviewDetailPresenter.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 05/12/26.
//

import Combine

public class ReviewDetailPresenter: ObservableObject {
  let review: ReviewModel

  init(review: ReviewModel) {
    self.review = review
  }
}

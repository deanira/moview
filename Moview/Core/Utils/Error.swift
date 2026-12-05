//
//  Error.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import Foundation

public enum EmptyError: Error {
  case empty
}

public enum NetworkError: Error {
  case http(code: Int, message: String)
  case custom(code: Int, message: String)
}

public enum DataError: Error {
  case decodingFail(code: Int, message: String)
  case custom(code: Int, message: String)
}

extension NetworkError {
  public static func requestFail(with code: Int) -> Self {
    switch code {
    case 300...399:
      return NetworkError.http(code: code, message: "seems like there was tangling on TMDB API.")
    case 400...499:
      return NetworkError.http(code: code, message: "seems like there was a problem with CineWatch.")
    case 500...599:
      return NetworkError.http(code: code, message: "seems like there was a problem TMDB API.")
    default:
      return NetworkError.custom(code: code, message: "seems like there was a problem contacting the TMDB API.")
    }
  }
}

extension NetworkError: LocalizedError {
  public var errorDescription: String? {
    switch self {
    case let .http(code, message):
      return "There was a problem with your request: \(message) (\(code))"
    case let .custom(code, message):
      return "There was a problem with your request: \(message) (\(code))"
    }
  }
}

extension DataError {
  public static func decoderError() -> Self {
    return DataError.decodingFail(code: -1, message: "seems like the data is in incorrect format.")
  }
}

extension DataError: LocalizedError {
  public var errorDescription: String? {
    switch self {
    case let .decodingFail(code, message):
      return "There was a problem while getting the movies: \(message) (\(code))"
    case let .custom(code, message):
      return "There was a problem with your request: \(message) (\(code))"
    }
  }
}

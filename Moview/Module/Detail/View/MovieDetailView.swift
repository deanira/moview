//
//  MovieDetailView.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

import SwiftUI

public struct MovieDetailView: View {
  @ObservedObject var presenter: MovieDetailPresenter

  @State var showAllCasts: Bool = false

  var movie: MovieModel

  public init(
    presenter: MovieDetailPresenter,
    movie: MovieModel
  ) {
    self.presenter = presenter
    self.movie = movie
  }

  public var body: some View {
    VStack {
      StateContainer(
        isLoading: presenter.movieState.isLoading,
        isError: presenter.movieState.isFailed,
        error: presenter.movieState.error,
        content: {
          ScrollView {
            StateContainer(
              isLoading: presenter.trailerKeyState.isLoading,
              isError: presenter.trailerKeyState.isFailed,
              error: presenter.trailerKeyState.error,
              content: {
                Group {
                  if let key = presenter.trailerKeyState.result, !key.isEmpty {
                    TrailerView(videoKey: key)
                  } else {
                    BackdropImage(
                      imageUrl: movie.higherResolutionBackdropUrl,
                      fullsize: true,
                      enableBorder: false
                    )
                  }
                }
                .padding(.bottom)
              },
              onRetry: { })

            VStack(alignment: .leading) {
              MovieHeader(movie, presenter: presenter)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.bottom)

              if let genres = presenter.movieState.result?.genreText,
                 !genres.isEmpty {
                MovieCompactDataCell(
                  title: "Genres",
                  value: genres
                )
                .padding(.bottom, 8)
              }

              MovieCompactDataCell(
                title: "Runtime",
                value: presenter.movieState.result?.runtimeFormatted ?? ""
              )
              .padding(.bottom, 8)

              MovieCompactDataCell(
                title: "Release Date",
                value: movie.releaseCompleteDate
              )
              .padding(.bottom)

              if !movie.overview.isEmpty {
                MovieDataCell(title: "About This Movie", value: movie.overview)
                  .padding(.bottom)
              }

              if let casts = presenter.castsState.result, !casts.isEmpty {
                HStack(alignment: .center) {
                  TextTitle("Casts")

                  Spacer()

                  Button(action: {
                    withAnimation {
                      showAllCasts.toggle()
                    }
                  }, label: {
                    PrimaryButton(showAllCasts ? "Show less" : "Show all" )
                  })
                }
                .padding(.bottom, 4)

                ForEach(casts.prefix(showAllCasts ? 10 : 5), id: \.id) { cast in
                  CastComponent(cast: cast)
                    .padding(.vertical, 4)
                }
              }

              if let productionHouse = presenter.movieState.result?.productionCompanyText,
                 !productionHouse.isEmpty {
                MovieDataCell(title: "Production House", value: productionHouse)
                  .padding(.bottom)
              }
            }.padding([.bottom, .horizontal])
          }
        },
        onRetry: {
          presenter.fetchMovieDetail(id: movie.id)
        })
    }
    .onAppear {
      if (presenter.movieState.result == nil) && !presenter.movieState.isFailed {
        presenter.fetchMovieDetail(id: movie.id)
        presenter.fetchTrailer(id: movie.id)
        Task {
          await presenter.fetchCasts(id: movie.id)
        }
      }
    }
    .navigationTitle("Movie Detail")
    .navigationBarTitleDisplayMode(.inline)
  }
}

struct MovieHeader: View {
  @ObservedObject var presenter: MovieDetailPresenter

  var movie: MovieModel

  init(_ movie: MovieModel, presenter: MovieDetailPresenter) {
    self.movie = movie
    self.presenter = presenter
  }

  var body: some View {
    HStack(alignment: .top) {
      PosterImage(imageUrl: movie.posterUrl)
        .fixedSize(horizontal: false, vertical: true)
        .padding(.trailing, 12)

      VStack(alignment: .leading) {
        HStack {
          TextTitle(movie.title)
            .fixedSize(horizontal: false, vertical: true)

          Spacer()

          RatingView(movie.voteAverage)
            .padding(.leading)
        }

        if let tagline = presenter.movieState.result?.tagline, !tagline.isEmpty {
          Text(tagline)
            .font(.system(size: 12))
            .foregroundColor(.gray)
            .italic()
            .fixedSize(horizontal: false, vertical: true)
            .padding(.bottom, 8)
        }

        HStack {
          TextBadge(movie.capitalLanguage)

          if movie.isAdultRated {
            TextBadge("Adult")
          }
        }
        .padding(.bottom, 8)

        presenter.navigationLinkBuilder(movieId: movie.id) {
          PrimaryButton("See reviews")
        }
      }
    }
  }
}

struct MovieCompactDataCell: View {
  var title: String
  var value: String

  var body: some View {
    HStack {
      TextTitle(title)

      Spacer()

      TextSubtitle(value)
    }
  }
}

struct MovieDataCell: View {
  var title: String
  var value: String

  var body: some View {
    VStack(alignment: .leading) {
      TextTitle(title)
        .padding(.bottom, 4)

      TextSubtitle(value)
        .fixedSize(horizontal: false, vertical: true)
    }
  }
}

struct TrailerView: View {
  let videoKey: String

  var body: some View {
    YouTubePlayer(videoKey: videoKey)
      .id(videoKey)
      .aspectRatio(16 / 9, contentMode: .fit)
      .frame(maxWidth: .infinity)
  }
}

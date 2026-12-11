//
//  Injection.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 04/12/26.
//

final class Injection {
  // MARK: - Repository
  private func provideGenreRepository() -> GenreRepositoryProtocol {
    let remote: GenreDataSource = GenreDataSource.shared
    return GenreRepository.sharedInstance(remote)
  }

  private func provideCastRepository() -> CastRepositoryProtocol {
    let remote: CastDataSource = CastDataSource.shared
    return CastRepository.sharedInstance(remote)
  }

  private func provideMovieDetailRepository() -> MovieDetailRepositoryProtocol {
    let remote: MovieDetailDataSource = MovieDetailDataSource.shared
    return MovieDetailRepository.sharedInstance(remote)
  }

  private func provideMovieRepository() -> MovieRepositoryProtocol {
    let remote: MovieDataSource = MovieDataSource.shared
    return MovieRepository.sharedInstance(remote)
  }

  private func provideReviewRepository() -> ReviewRepositoryProtocol {
    let remote: ReviewDataSource = ReviewDataSource.shared
    return ReviewRepository.sharedInstance(remote)
  }

  private func provideVideoRepository() -> VideoRepositoryProtocol {
    let remote: VideoDataSource = VideoDataSource.shared
    return VideoRepository.sharedInstance(remote)
  }

  // MARK: - Interactor
  public func provideGenre() -> GenreUseCase {
    let repository = provideGenreRepository()
    return GenreInteractor(repository: repository)
  }

  public func provideCast() -> CastUseCase {
    let repository = provideCastRepository()
    return CastInteractor(repository: repository)
  }

  public func provideDetail() -> DetailUseCase {
    let repository = provideMovieDetailRepository()
    return DetailInteractor(repository: repository)
  }

  public func provideDiscover() -> DiscoverUseCase {
    let repository = provideMovieRepository()
    return DiscoverInteractor(repository: repository)
  }

  public func provideReview() -> ReviewUseCase {
    let repository = provideReviewRepository()
    return ReviewInteractor(repository: repository)
  }

  public func provideVideo() -> VideoUseCase {
    let repository = provideVideoRepository()
    return VideoInteractor(repository: repository)
  }

  // MARK: - Presenter
  public func provideGenrePresenter() -> GenrePresenter {
    return GenrePresenter(genreUseCase: provideGenre())
  }

  public func provideDetailPresenter() -> MovieDetailPresenter {
    return MovieDetailPresenter(
      detailUseCase: provideDetail(),
      castUseCase: provideCast(),
      videoUseCase: provideVideo()
    )
  }

  public func provideMovieListPresenter() -> MovieListPresenter {
    return MovieListPresenter(discoverUseCase: provideDiscover())
  }

  public func provideReviewListPresenter() -> ReviewListPresenter {
    return ReviewListPresenter(reviewUseCase: provideReview())
  }
}

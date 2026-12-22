import 'package:filmliste_christoph_tripp/data/models/movie.dart';

class FakeMovieRepo {
  final List<Movie> _movies = [
    const Movie(
      id: '1',
      title: 'Findet Nemo',
      genre: Genre.animation,
      year: 2003,
      durationInMinutes: 100,
      rating: 8.2,
      isWatched: true,
    ),
    const Movie(
      id: '2',
      title: 'Inception',
      genre: Genre.scifi,
      year: 2010,
      durationInMinutes: 148,
      rating: 8.8,
      isWatched: true,
    ),
    const Movie(
      id: '3',
      title: 'Der Herr der Ringe: Die Gefährten',
      genre: Genre.action,
      year: 2001,
      durationInMinutes: 178,
      rating: 8.9,
    ),
    const Movie(
      id: '4',
      title: 'Ziemlich beste Freunde',
      genre: Genre.comedy,
      year: 2011,
      durationInMinutes: 112,
      rating: 8.5,
      isWatched: true,
    ),
    const Movie(
      id: '5',
      title: 'Die Verurteilten',
      genre: Genre.drama,
      year: 1994,
      durationInMinutes: 142,
      rating: 9.3,
    ),
    const Movie(
      id: '6',
      title: 'Interstellar',
      genre: Genre.scifi,
      year: 2014,
      durationInMinutes: 169,
      rating: 8.7,
    ),
  ];

  List<Movie> getMovies() {
    return _movies;
  }
}

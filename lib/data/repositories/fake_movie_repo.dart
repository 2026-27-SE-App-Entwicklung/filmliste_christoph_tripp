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
      note: 'Familienfilm',
    ),
    const Movie(
      id: '2',
      title: 'Inception',
      genre: Genre.scifi,
      year: 2010,
      durationInMinutes: 148,
      rating: 8.8,
      isWatched: true,
      note: 'Nochmal anschauen',
    ),
    const Movie(
      id: '3',
      title: 'Der Herr der Ringe: Die Gefährten',
      genre: Genre.action,
      year: 2001,
      durationInMinutes: 178,
      rating: 8.9,
      note: 'mein absoluter Lieblingsfilm und die Teile danach auch!'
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
    const Movie(
      id: '7',
      title: 'Zurück in die Zukunft',
      genre: Genre.scifi,
      year: 1985,
      durationInMinutes: 116,
      rating: 8.5,
      isWatched: true,
    ),
  ];

  List<Movie> getMovies() {
    return _movies;
  }

  void printAllTitles() {
    for (var i = 0; i < _movies.length; i++) {
      print('${i + 1}. ${_movies[i].title}');
    }
  }

  int getTotalDuration() {
    var summe = 0;
    for (final movie in _movies) {
      summe += movie.durationInMinutes;
    }
    return summe;
  }

  int countMoviesForEvening(int availableMinutes) {
    var i = 0;
    var remainingMinutes = availableMinutes;
    while (i < _movies.length &&
        _movies[i].durationInMinutes <= remainingMinutes) {
      remainingMinutes -= _movies[i].durationInMinutes;
      i++;
    }
    return i;
  }

  List<Movie> getMoviesByGenre(Genre genre) =>
      _movies.where((movie) => movie.genre == genre).toList();

  List<Movie> getUnwatchedMovies() =>
      _movies.where((movie) => !movie.isWatched).toList();

  List<Movie> getTopMovies() =>
      _movies.where((movie) => movie.rating >= 8.0).toList();

  List<String> getAllTitles() =>
      _movies.map((movie) => movie.title).toList();

  Map<Genre, int> countMoviesByGenre() {
    final counts = <Genre, int>{};
    for (final movie in _movies) {
      counts[movie.genre] = (counts[movie.genre] ?? 0) + 1;
    }
    return counts;
  }

  Movie? getMovieById(String id) {
    for (final movie in _movies) {
      if (movie.id == id) {
        return movie;
      }
    }
    return null;
  }
// Das Laden wird hier simuliert
  Future<List<Movie>> loadMovies() async {
    await Future.delayed(const Duration(seconds: 2));
    return _movies;
  }
}

enum Genre {
  action,
  comedy,
  drama,
  scifi,
  animation,
  other,
}

class Movie {
  final String id;
  final String title;
  final Genre genre;
  final int year;
  final int durationInMinutes;
  final double rating;
  final bool isWatched;

  const Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.year,
    required this.durationInMinutes,
    required this.rating,
    this.isWatched = false,
  });

  const Movie.unknown()
    : this(
        id: '0',
        title: 'Unbekannt',
        genre: Genre.other,
        year: 0,
        durationInMinutes: 0,
        rating: 0.0,
      );

  double getDurationInHours() => durationInMinutes / 60;

  void printInfo() {
    print('$title ($year), $durationInMinutes min, Bewertung $rating');
  }
}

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
}

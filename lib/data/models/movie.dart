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

  String getGenreAsString() {
    return switch (genre) {
      Genre.action => 'Action',
      Genre.comedy => 'Komödie',
      Genre.drama => 'Drama',
      Genre.scifi => 'Science-Fiction',
      Genre.animation => 'Animation',
      Genre.other => 'Sonstiges',
    };
  }

  String _getWatchedText() => isWatched ? 'gesehen' : 'noch offen';

  void printInfo() {
    print(
      '$title ($year) – ${getGenreAsString()}, $durationInMinutes min, Bewertung $rating (${_getWatchedText()})',
    );
  }
}

// Eine Funktion steht eigenständig außerhalb einer Klasse, während eine Methode zu einer Klasse gehört und auf deren Eigenschaften zugreifen kann.
String formatDuration(int minutes) {
  final hours = minutes ~/ 60;
  final remainingMinutes = minutes % 60;
  return '$hours h $remainingMinutes min';
}

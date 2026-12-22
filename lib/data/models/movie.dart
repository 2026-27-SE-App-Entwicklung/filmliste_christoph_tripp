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
  final String? note;

  const Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.year,
    required this.durationInMinutes,
    required this.rating,
    this.isWatched = false,
    this.note,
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

  String getNoteText() => note ?? 'Keine Notiz';

  String getRatingText() {
    if (rating >= 8.0) {
      return 'Meisterwerk';
    } else if (rating >= 6.0) {
      return 'Sehenswert';
    } else if (rating >= 4.0) {
      return 'Geht so';
    } else {
      return 'Zeitverschwendung';
    }
  }

  void printInfo() {
    print(
      '$title ($year) – ${getGenreAsString()}, $durationInMinutes min, Bewertung $rating (${_getWatchedText()})',
    );
  }
}

String formatDuration(int minutes) {
  final hours = minutes ~/ 60;
  final remainingMinutes = minutes % 60;
  return '$hours h $remainingMinutes min';
}

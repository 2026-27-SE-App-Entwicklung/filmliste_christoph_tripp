import 'package:flutter/material.dart';
import 'package:filmliste_christoph_tripp/data/models/movie.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  Color _getGenreColor() {
    return switch (movie.genre) {
      Genre.action => Colors.red,
      Genre.comedy => Colors.amber,
      Genre.drama => Colors.indigo,
      Genre.scifi => Colors.teal,
      Genre.animation => Colors.orange,
      Genre.other => Colors.blueGrey,
    };
  }

  @override
  Widget build(BuildContext context) {
    final genreColor = _getGenreColor();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Icon(
          movie.isWatched ? Icons.check_circle : Icons.circle_outlined,
          color: movie.isWatched ? Colors.green : Colors.grey,
        ),
        title: Text(movie.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${movie.getGenreAsString()} · ${movie.year}',
              style: TextStyle(color: genreColor),
            ),
            if (movie.note != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  movie.getNoteText(),
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
              ),
          ],
        ),
        trailing: Text(
          '${movie.rating}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

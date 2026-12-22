import 'package:flutter/material.dart';
import 'package:filmliste_christoph_tripp/data/models/movie.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(movie.title),
        subtitle: Text('${movie.getGenreAsString()} · ${movie.year}'),
        trailing: Text('${movie.rating}'),
      ),
    );
  }
}

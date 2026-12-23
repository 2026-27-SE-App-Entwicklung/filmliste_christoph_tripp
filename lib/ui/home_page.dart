import 'package:flutter/material.dart';
import 'package:filmliste_christoph_tripp/data/models/movie.dart';
import 'package:filmliste_christoph_tripp/data/repositories/fake_movie_repo.dart';
import 'package:filmliste_christoph_tripp/ui/movie_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = FakeMovieRepo();
    final movies = repo.getMovies();
    final totalDuration = repo.getTotalDuration();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meine Filmliste'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                for (var movie in movies) MovieCard(movie: movie),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Gesamtdauer: ${formatDuration(totalDuration)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}

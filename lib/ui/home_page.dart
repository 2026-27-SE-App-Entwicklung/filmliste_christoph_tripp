import 'package:flutter/material.dart';
import 'package:filmliste_christoph_tripp/data/repositories/fake_movie_repo.dart';
import 'package:filmliste_christoph_tripp/ui/movie_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final movie = FakeMovieRepo().getMovies().first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meine Filmliste'),
      ),
      body: Center(
        child: MovieCard(movie: movie),
      ),
    );
  }
}

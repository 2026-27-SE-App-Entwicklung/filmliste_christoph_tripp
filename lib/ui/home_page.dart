import 'package:flutter/material.dart';
import 'package:filmliste_christoph_tripp/data/repositories/fake_movie_repo.dart';
import 'package:filmliste_christoph_tripp/ui/movie_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final movies = FakeMovieRepo().getMovies();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meine Filmliste'),
      ),
      body: ListView(
        children: [
          for (var movie in movies) MovieCard(movie: movie),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:filmliste_christoph_tripp/data/models/movie.dart';
import 'package:filmliste_christoph_tripp/data/repositories/fake_movie_repo.dart';
import 'package:filmliste_christoph_tripp/ui/movie_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _repo = FakeMovieRepo();
  List<Movie>? _movies;
  bool _showOnlyUnwatched = false;

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  Future<void> _loadMovies() async {
    final movies = await _repo.loadMovies();
    if (!mounted) return;
    setState(() {
      _movies = movies;
    });
  }

  @override
  Widget build(BuildContext context) {
    final loadedMovies = _movies;

    if (loadedMovies == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Meine Filmliste'),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final movies = _showOnlyUnwatched
        ? loadedMovies.where((movie) => !movie.isWatched).toList()
        : loadedMovies;
    final totalDuration = _repo.getTotalDuration();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meine Filmliste'),
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Nur ungesehene Filme'),
            value: _showOnlyUnwatched,
            onChanged: (value) {
              setState(() {
                _showOnlyUnwatched = value;
              });
            },
          ),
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

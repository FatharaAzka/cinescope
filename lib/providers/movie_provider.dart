
import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../data/dummy_movies.dart';

class MovieProvider extends ChangeNotifier {
  final List<Movie> _movies = dummyMovies;

  String _searchQuery = '';
  String _selectedGenre = 'All';

  String get searchQuery => _searchQuery;
  String get selectedGenre => _selectedGenre;

  List<Movie> get movies {
    return _movies.where((movie) {
      final matchesGenre = _selectedGenre == 'All' ||
          movie.genre == _selectedGenre;

      final matchesSearch = movie.title
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());

      return matchesGenre && matchesSearch;
    }).toList();
  }

  void searchMovies(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void filterByGenre(String genre) {
    _selectedGenre = genre;
    notifyListeners();
  }

  void toggleFavorite(Movie movie) {
    movie.isFavorite = !movie.isFavorite;
    notifyListeners();
  }
}


class Movie {
  final String title;
  final String genre;
  final String year;
  final String rating;
  final String poster;
  final String description;
  final bool isFeatured;

  bool isFavorite;

  Movie({
    required this.title,
    required this.genre,
    required this.year,
    required this.rating,
    required this.poster,
    required this.description,
    this.isFeatured = false,
    this.isFavorite = false,
  });
}

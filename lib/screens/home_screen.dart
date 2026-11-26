
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/movie_provider.dart';
import '../data/dummy_movies.dart';
import '../widgets/featured_movie.dart';
import '../widgets/movie_card.dart';
import '../widgets/genre_filter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MovieProvider>(
      builder: (context, movieProvider, child) {
        final featuredMovie = dummyMovies.firstWhere(
              (movie) => movie.isFeatured,
        );

        final movies = movieProvider.movies;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HEADER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CineScope',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Discover your next favorite movie',
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const CircleAvatar(
                        backgroundColor: Color(0xFF29243D),
                        child: Icon(
                          Icons.movie_outlined,
                          color: Color(0xFFC4B5FD),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // SEARCH BAR
                  TextField(
                    onChanged: movieProvider.searchMovies,
                    decoration: InputDecoration(
                      hintText: 'Search movies...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: const Color(0xFF201E2C),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // GENRE TITLE
                  const Text(
                    'Explore Genres',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // GENRE FILTER
                  const GenreFilter(),

                  const SizedBox(height: 28),

                  // FEATURED MOVIE
                  const Text(
                    'Featured Movie',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  FeaturedMovie(movie: featuredMovie),

                  const SizedBox(height: 28),

                  // POPULAR MOVIES
                  const Text(
                    'Popular Movies',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    height: 265,
                    child: movies.isEmpty
                        ? const Center(
                      child: Text(
                        'No movies found',
                        style: TextStyle(
                          color: Colors.white60,
                        ),
                      ),
                    )
                        : ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: movies.length,
                      separatorBuilder: (_, __) =>
                      const SizedBox(width: 14),
                      itemBuilder: (context, index) {
                        final movie = movies[index];

                        return MovieCard(
                          movie: movie,
                          onFavoriteTap: () {
                            movieProvider.toggleFavorite(movie);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

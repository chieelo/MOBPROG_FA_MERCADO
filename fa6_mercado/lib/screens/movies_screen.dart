
import 'package:fa6_mercado/data/movie.dart';
import 'package:fa6_mercado/models/app_user.dart';
import 'package:flutter/material.dart';
import 'package:fa6_mercado/models/users.dart';
import 'package:fa6_mercado/models/movies.dart';
import 'package:fa6_mercado/screens/login_screen.dart';

class AppColors {
  AppColors._();

  static const Color blue = Colors.indigo;
  static const Color paleBlue = Color(0xFFE8EAF6);
  static const Color muted = Color(0xFF9AA3B2);
  static const Color danger = Color(0xFFE53935);
  static const Color text = Color(0xFF263238);
}

class ListScreen extends StatefulWidget {
  final AppUser user;

  const ListScreen({
    super.key,
    required this.user,
  });

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  late List<Movies> _movies;

  @override
  void initState() {
    super.initState();

    // Load movies from Movie data
    _movies = Movie.movies.toList();
  }

  void _deleteMovie(Movies movie, int index) {
    setState(() {
      _movies.removeWhere((e) => e.id == movie.id);
    });

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${movie.title}" deleted'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            setState(() {
              _movies.insert(
                index.clamp(0, _movies.length),
                movie,
              );
            });
          },
        ),
      ),
    );
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const AuthScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Movies',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Colors.indigo,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Back to home',
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.home_outlined),
          ),
          IconButton(
            tooltip: 'Log out',
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${widget.user.name}',
            ),

            const SizedBox(height: 5),

            const Text(
              'Your Movie Collection.',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.w800,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '${_movies.length} movies in your collection',
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: _movies.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.movie_outlined,
                            size: 54,
                            color: Color(0xFFB4BDCE),
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No movies available',
                            style: TextStyle(
                              color: AppColors.muted,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      itemCount: _movies.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: 10),

                      itemBuilder: (context, index) {
                        final movie = _movies[index];

                        return Dismissible(
                          key: ValueKey(movie.id),
                          direction: DismissDirection.endToStart,

                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(
                              right: 20,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE5E5),
                              borderRadius:
                                  BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.delete_outline,
                              color: AppColors.danger,
                            ),
                          ),

                          onDismissed: (_) {
                            _deleteMovie(movie, index);
                          },

                          child: Container(
                            padding: const EdgeInsets.all(17),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(16),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x08000000),
                                  blurRadius: 12,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),

                            child: Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.paleBlue,
                                    borderRadius:
                                        BorderRadius.circular(13),
                                  ),
                                  child: const Icon(
                                    Icons.movie_rounded,
                                    color: AppColors.blue,
                                    size: 26,
                                  ),
                                ),

                                const SizedBox(width: 13),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        movie.title,
                                        style: const TextStyle(
                                          fontWeight:
                                              FontWeight.w700,
                                          fontSize: 15,
                                          color: AppColors.text,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      Text(
                                        'Year: ${movie.year}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(width: 8),

                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.star_rounded,
                                      color: Colors.amber,
                                      size: 19,
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      movie.ratings,
                                      style: const TextStyle(
                                        fontWeight:
                                            FontWeight.w700,
                                        color: AppColors.text,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Tip: Swipe a movie to the left to remove it.',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFFA0A7B5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

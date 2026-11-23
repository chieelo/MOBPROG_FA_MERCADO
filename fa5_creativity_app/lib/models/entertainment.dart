class Entertainment {
  final int id;
  final String title;
  final String overview;
  final String posterPath;
  final String releaseDate;
  final double rating;
  final String type;

  const Entertainment({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.releaseDate,
    required this.rating,
    required this.type,
  });

  factory Entertainment.fromJson(
    Map<String, dynamic> json,
    String type,
  ) {
    return Entertainment(
      id: json['id'] ?? 0,
      title: (json['title'] ?? json['name'] ?? 'Untitled').toString(),
      overview: (json['overview'] ?? 'No description available.').toString(),
      posterPath: (json['poster_path'] ?? '').toString(),
      releaseDate: (
        json['release_date'] ??
        json['first_air_date'] ??
        ''
      ).toString(),
      rating: (json['vote_average'] as num?)?.toDouble() ?? 0,
      type: type,
    );
  }

  String get posterUrl {
    if (posterPath.isEmpty) return '';

    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }
}

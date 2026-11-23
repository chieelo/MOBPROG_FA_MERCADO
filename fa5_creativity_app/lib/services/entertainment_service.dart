import 'dart:convert';
import 'dart:math';
import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:http/http.dart' as http;
import '../models/entertainment.dart';

class EntertainmentService {
  static const String _accessToken = String.fromEnvironment(
    'TMDB_ACCESS_TOKEN',
  );

  final Random _random = Random();

  Future<Entertainment> getRecommendation(String category) async {
    if (_accessToken.isEmpty) {
      throw Exception('TMDb API token is not configured. Run with the access token.');
    }

    final type = _random.nextBool() ? 'movie' : 'tv';

    final genres = _getGenres(category, type);

    final uri = Uri.parse(
      '${AppConfig.tmdbBaseUrl}/discover/$type',
    ).replace(
      queryParameters: {
        'language': 'en-US',
        'sort_by': 'popularity.desc',
        'vote_count.gte': '20',
        'with_genres': genres,
        'page': '1',
      },
    );

    final response = await http.get(
      uri,
      headers: {
        'Authorization': 'Bearer $_accessToken',
        'accept': 'application/json',
      },
    ).timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception('Unable to get what the universe wants to tell you.');
    }

    final data = jsonDecode(response.body);
    final results = data['results'] as List;

    if (results.isEmpty) {
      throw Exception('The universe is in a spiral. Try again.');
    }

    final availableResults = results
        .whereType<Map<String, dynamic>>()
        .where((item) => item['poster_path'] != null)
        .toList();

    if (availableResults.isEmpty) {
      throw Exception('The universe is in a spiral. Try again.');
    }

    final selected = availableResults[
      _random.nextInt(availableResults.length)
    ];

    return Entertainment.fromJson(selected, type);
  }

  String _getGenres(String category, String type) {
    switch (category.toLowerCase()) {
      case 'love':
        return '10749,18';

      case 'life':
        return type == 'movie' ? '12,18,10751' : '18,10759';

      case 'career':
        return '18,35';

      case 'study':
        return type == 'movie' ? '99,36' : '99';

      default:
        return type == 'movie' ? '12,18' : '18';
    }
  }

}
import 'dart:convert';
import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:http/http.dart' as http;
import '../models/meme.dart';

class MemeService {
  Future<List<Meme>> getMemes() async {
    try {
      final response = await http
          .get(Uri.parse(AppConfig.memeBaseUrl))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception('Unable to get what the universe wants to tell you.');
      }

      final data = jsonDecode(response.body);

      if (data is! Map<String, dynamic> ||
          data['success'] != true) {
        throw Exception('The universe returned an error.');
      }

      final List memes = data['data']['memes'];

      return memes
          .map((item) => Meme.fromJson(item))
          .where((meme) => meme.url.isNotEmpty)
          .toList();
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception(
        'Something went wrong while loading memes.',
      );
    }
  }
}
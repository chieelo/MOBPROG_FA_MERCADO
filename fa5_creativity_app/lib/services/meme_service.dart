import 'dart:async';
import 'dart:convert';
import 'dart:io';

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
        throw Exception(
          'Unable to load memes. Please try again later.',
        );
      }

      final data = jsonDecode(response.body);

      if (data is! Map<String, dynamic> ||
          data['success'] != true) {
        throw Exception(
          'The universe returned an error.',
        );
      }

      final memeData = data['data'];

      if (memeData is! Map<String, dynamic> ||
          memeData['memes'] is! List) {
        throw Exception(
          'Invalid meme data received from the server.',
        );
      }

      final List memes = memeData['memes'];

      final results = memes
          .map((item) => Meme.fromJson(item))
          .where((meme) => meme.url.isNotEmpty)
          .toList();

      if (results.isEmpty) {
        throw Exception(
          'No memes available right now. Try again later.',
        );
      }

      return results;

    } on SocketException {
      throw Exception(
        'No internet connection. Please check your connection and try again.',
      );

    } on TimeoutException {
      throw Exception(
        'The request took too long. Please check your internet connection and try again.',
      );

    } on http.ClientException {
      throw Exception(
        'Unable to connect to the server. Please try again.',
      );

    } on FormatException {
      throw Exception(
        'Invalid response received. Please try again later.',
      );

    } catch (e) {
      rethrow;
    }
  }
}

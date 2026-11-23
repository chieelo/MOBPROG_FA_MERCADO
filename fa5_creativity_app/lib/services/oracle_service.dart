import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:http/http.dart' as http;

import '../models/fortune.dart';

class OracleService {
  Future<Fortune> getFortune() async {
    try {
      final response = await http
          .get(Uri.parse(AppConfig.oracleBaseUrl))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception(
          'Unable to contact the oracle. Please try again later.',
        );
      }

      final data = jsonDecode(response.body);

      if (data is! Map<String, dynamic> ||
          data['answer'] == null) {
        throw Exception(
          'Invalid oracle response. The universe is unclear.',
        );
      }

      return Fortune.fromJson(data);

    } on SocketException {
      throw Exception(
        'No internet connection. Please check your connection and try again.',
      );

    } on TimeoutException {
      throw Exception(
        'The oracle is taking too long to respond. Please try again.',
      );

    } on http.ClientException {
      throw Exception(
        'Unable to connect to the oracle. Please try again.',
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

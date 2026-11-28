import 'dart:convert';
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
        throw Exception('Unable to contact the oracle.');
      }

      final data = jsonDecode(response.body);

      if (data is! Map<String, dynamic> || data['answer'] == null) {
        throw Exception('Invalid oracle response.');
      }

      return Fortune.fromJson(data);
    } catch (e) {
      if (e is Exception) rethrow;

      throw Exception('Something went wrong.');
    }
  }
}

// 
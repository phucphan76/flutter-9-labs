import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkHelper {
  NetworkHelper(this.url, {http.Client? client})
      : _client = client ?? http.Client();

  final String url;
  final http.Client _client;

  Future<Map<String, dynamic>> getData() async {
    final Uri uri = Uri.parse(url);
    final http.Response response =
        await _client.get(uri).timeout(const Duration(seconds: 12));

    if (response.statusCode == 200) {
      final dynamic decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      throw Exception('Unexpected response format from weather server.');
    } else if (response.statusCode == 401) {
      throw Exception(
        'Invalid or missing OpenWeatherMap API key (HTTP 401).',
      );
    } else if (response.statusCode == 404) {
      throw Exception('City not found. Please check the city name.');
    } else {
      throw Exception(
        'Failed to load weather data (HTTP ${response.statusCode}).',
      );
    }
  }
}

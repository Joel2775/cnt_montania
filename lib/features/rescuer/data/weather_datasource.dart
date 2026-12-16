import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../domain/weather_info.dart';

class WeatherDataSource {
  const WeatherDataSource({this.client});

  final http.Client? client;

  Future<WeatherInfo> getWeather({
    required double latitude,
    required double longitude,
  }) async {
    final base =
        dotenv.env['OPEN_METEO_URL'] ??
        'https://api.open-meteo.com/v1/forecast';
    final uri = Uri.parse(base).replace(
      queryParameters: {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'current': 'temperature_2m,wind_speed_10m',
      },
    );
    final httpClient = client;
    final response = httpClient == null
        ? await http.get(uri)
        : await httpClient.get(uri);
    if (response.statusCode != 200) {
      throw HttpException(
        'Open-Meteo respondió con estado ${response.statusCode}.',
      );
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final current = data['current'] as Map<String, dynamic>;
    return WeatherInfo(
      temperatureCelsius: (current['temperature_2m'] as num).toDouble(),
      windSpeedKmh: (current['wind_speed_10m'] as num).toDouble(),
    );
  }
}

class HttpException implements Exception {
  const HttpException(this.message);

  final String message;

  @override
  String toString() => message;
}

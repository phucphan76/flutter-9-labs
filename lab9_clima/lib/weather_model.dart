import 'package:flutter/material.dart';
import 'config/api_config.dart';
import 'location.dart';
import 'networking.dart';

class WeatherData {
  const WeatherData({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.windSpeed,
    required this.description,
    required this.conditionId,
    required this.timezoneOffsetSeconds,
  });

  final String cityName;
  final String country;
  final double temperature;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final double windSpeed;
  final String description;
  final int conditionId;
  final int timezoneOffsetSeconds;

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final wind = (json['wind'] as Map<String, dynamic>?) ?? const {};
    final sys = (json['sys'] as Map<String, dynamic>?) ?? const {};
    final weatherList = json['weather'] as List<dynamic>;
    final weather = weatherList.first as Map<String, dynamic>;

    return WeatherData(
      cityName: (json['name'] as String?) ?? 'Unknown',
      country: (sys['country'] as String?) ?? '',
      temperature: (main['temp'] as num).toDouble(),
      feelsLike: (main['feels_like'] as num).toDouble(),
      tempMin: (main['temp_min'] as num).toDouble(),
      tempMax: (main['temp_max'] as num).toDouble(),
      humidity: (main['humidity'] as num).toInt(),
      windSpeed: ((wind['speed'] as num?) ?? 0).toDouble(),
      description: (weather['description'] as String?) ?? '',
      conditionId: (weather['id'] as num).toInt(),
      timezoneOffsetSeconds: ((json['timezone'] as num?) ?? 0).toInt(),
    );
  }

  String get locationLabel =>
      country.isNotEmpty ? '$cityName, $country' : cityName;
}

class WeatherModel {
  Future<WeatherData> getLocationWeather() async {
    _ensureApiKey();
    final location = Location();
    await location.getCurrentLocation();

    final url =
        '${ApiConfig.openWeatherBaseUrl}?lat=${location.latitude}&lon=${location.longitude}&appid=${ApiConfig.openWeatherApiKey}&units=metric';
    final networkHelper = NetworkHelper(url);
    final json = await networkHelper.getData();
    return WeatherData.fromJson(json);
  }

  Future<WeatherData> getCityWeather(String cityName) async {
    _ensureApiKey();
    final trimmed = cityName.trim();
    if (trimmed.isEmpty) {
      throw Exception('Please enter a city name.');
    }

    final encodedCity = Uri.encodeQueryComponent(trimmed);
    final url =
        '${ApiConfig.openWeatherBaseUrl}?q=$encodedCity&appid=${ApiConfig.openWeatherApiKey}&units=metric';
    final networkHelper = NetworkHelper(url);
    final json = await networkHelper.getData();
    return WeatherData.fromJson(json);
  }

  void _ensureApiKey() {
    if (!ApiConfig.hasApiKey) {
      throw Exception(
        'OpenWeatherMap API key is not configured. Run with --dart-define=OWM_API_KEY=<your_key>.',
      );
    }
  }

  static ({IconData icon, Color color}) getWeatherIcon(int condition) {
    if (condition < 300) {
      return (icon: Icons.thunderstorm_rounded, color: const Color(0xFF5C6BC0));
    } else if (condition < 400) {
      return (icon: Icons.grain_rounded, color: const Color(0xFF42A5F5));
    } else if (condition < 600) {
      return (icon: Icons.umbrella_rounded, color: const Color(0xFF1E88E5));
    } else if (condition < 700) {
      return (icon: Icons.ac_unit_rounded, color: const Color(0xFF29B6F6));
    } else if (condition < 800) {
      return (icon: Icons.foggy, color: const Color(0xFF78909C));
    } else if (condition == 800) {
      return (icon: Icons.wb_sunny_rounded, color: const Color(0xFFFFA726));
    } else if (condition == 801 || condition == 802) {
      return (icon: Icons.wb_cloudy_rounded, color: const Color(0xFF42A5F5));
    } else {
      return (icon: Icons.cloud_rounded, color: const Color(0xFF2196F3));
    }
  }

  static String formatLocalTime(int timezoneOffsetSeconds) {
    final DateTime local = DateTime.now()
        .toUtc()
        .add(Duration(seconds: timezoneOffsetSeconds));
    final int hour12 = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final String minute = local.minute.toString().padLeft(2, '0');
    final String period = local.hour >= 12 ? 'PM' : 'AM';
    return '$hour12:$minute $period local time';
  }
}

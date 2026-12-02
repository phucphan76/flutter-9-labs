class ApiConfig {
  static const String openWeatherApiKey = String.fromEnvironment(
    'OWM_API_KEY',
    defaultValue: '',
  );

  static const String openWeatherBaseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  static bool get hasApiKey => openWeatherApiKey.trim().isNotEmpty;
}

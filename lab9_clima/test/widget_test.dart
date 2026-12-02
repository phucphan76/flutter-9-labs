import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab9_clima/screens/weather_screen.dart';
import 'package:lab9_clima/weather_model.dart';

void main() {
  test('WeatherData parses OpenWeatherMap JSON accurately', () {
    final sampleJson = <String, dynamic>{
      'name': 'Hanoi',
      'sys': <String, dynamic>{'country': 'VN'},
      'timezone': 25200,
      'main': <String, dynamic>{
        'temp': 22.4,
        'feels_like': 22.1,
        'temp_min': 21.8,
        'temp_max': 23.0,
        'humidity': 84,
      },
      'wind': <String, dynamic>{'speed': 1.24},
      'weather': <dynamic>[
        <String, dynamic>{
          'id': 804,
          'description': 'overcast clouds',
        },
      ],
    };

    final weather = WeatherData.fromJson(sampleJson);
    expect(weather.locationLabel, 'Hanoi, VN');
    expect(weather.temperature.round(), 22);
    expect(weather.humidity, 84);
    expect(weather.description, 'overcast clouds');
  });

  testWidgets('WeatherScreen renders weather details and search bar',
      (tester) async {
    const sample = WeatherData(
      cityName: 'Hanoi',
      country: 'VN',
      temperature: 22.0,
      feelsLike: 22.0,
      tempMin: 22.0,
      tempMax: 22.0,
      humidity: 84,
      windSpeed: 1.24,
      description: 'overcast clouds',
      conditionId: 804,
      timezoneOffsetSeconds: 25200,
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: WeatherScreen(
          initialWeather: sample,
          autoFetchOnInit: false,
        ),
      ),
    );

    expect(find.text('Weather App'), findsOneWidget);
    expect(find.text('Hanoi, VN'), findsOneWidget);
    expect(find.text('22°C'), findsWidgets);
    expect(find.text('overcast clouds'), findsOneWidget);
    expect(find.text('84%'), findsOneWidget);
    expect(find.text('1.24 m/s'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
  });
}

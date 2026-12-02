import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../weather_model.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({
    super.key,
    this.initialWeather,
    this.autoFetchOnInit = true,
  });

  final WeatherData? initialWeather;
  final bool autoFetchOnInit;

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherModel _weatherModel = WeatherModel();
  final TextEditingController _cityController = TextEditingController();

  WeatherData? _weather;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _weather = widget.initialWeather;
    if (_weather == null && widget.autoFetchOnInit) {
      _loadCurrentLocationWeather();
    }
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  Future<void> _loadCurrentLocationWeather() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final data = await _weatherModel.getLocationWeather();
      if (!mounted) return;
      setState(() {
        _weather = data;
        _isLoading = false;
      });
    } catch (e) {
      // If GPS fails (e.g., permission denied), gracefully try Hanoi as initial city
      try {
        final fallback = await _weatherModel.getCityWeather('Hanoi');
        if (!mounted) return;
        setState(() {
          _weather = fallback;
          _isLoading = false;
        });
      } catch (cityError) {
        if (!mounted) return;
        setState(() {
          _errorMessage = cityError.toString().replaceFirst('Exception: ', '');
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _searchCity() async {
    final city = _cityController.text.trim();
    if (city.isEmpty) {
      return;
    }
    FocusScope.of(context).unfocus();

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final data = await _weatherModel.getCityWeather(city);
      if (!mounted) return;
      setState(() {
        _weather = data;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      appBar: AppBar(
        title: const Text(
          'Weather App',
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.5,
        actions: <Widget>[
          IconButton(
            tooltip: 'Use current GPS location',
            icon: const Icon(Icons.my_location, color: Color(0xFF2196F3)),
            onPressed: _isLoading ? null : _loadCurrentLocationWeather,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _buildSearchBar(),
              const SizedBox(height: 28),
              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 80.0),
                  child: SpinKitFadingCircle(
                    color: Color(0xFF2196F3),
                    size: 56.0,
                  ),
                )
              else if (_errorMessage != null)
                _buildErrorCard(_errorMessage!)
              else if (_weather != null)
                _buildWeatherContent(_weather!)
              else
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 64.0),
                  child: Center(
                    child: Text(
                      'Enter a city name or tap the GPS icon to check the weather.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF6B7280), fontSize: 16),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: <Widget>[
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: TextField(
              key: const ValueKey('city_search_field'),
              controller: _cityController,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _searchCity(),
              decoration: const InputDecoration(
                hintText: 'Enter city name (e.g., Hanoi)',
                hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                prefixIcon: Icon(Icons.search, color: Color(0xFF6B7280)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        ElevatedButton.icon(
          key: const ValueKey('city_search_button'),
          onPressed: _isLoading ? null : _searchCity,
          icon: const Icon(Icons.search, size: 18),
          label: const Text('Search'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2196F3),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 2,
          ),
        ),
      ],
    );
  }

  Widget _buildErrorCard(String message) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Column(
        children: <Widget>[
          Icon(Icons.cloud_off_rounded, size: 52, color: Colors.red.shade400),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF374151),
              fontSize: 15,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _loadCurrentLocationWeather,
            icon: const Icon(Icons.refresh),
            label: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherContent(WeatherData weather) {
    final iconStyle = WeatherModel.getWeatherIcon(weather.conditionId);
    final localTimeText =
        WeatherModel.formatLocalTime(weather.timezoneOffsetSeconds);

    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.location_on,
              color: Color(0xFF2196F3),
              size: 22,
            ),
            const SizedBox(width: 4),
            Text(
              weather.locationLabel,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          localTimeText,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 28),
        Icon(
          iconStyle.icon,
          size: 108,
          color: iconStyle.color,
        ),
        const SizedBox(height: 12),
        Text(
          weather.description,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '${weather.temperature.round()}°C',
          style: const TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111827),
          ),
        ),
        Text(
          'Feels like ${weather.feelsLike.round()}°C',
          style: const TextStyle(
            fontSize: 15,
            color: Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: <Widget>[
            Expanded(
              child: _buildMetricCard(
                icon: Icons.water_drop_outlined,
                label: 'Humidity',
                value: '${weather.humidity}%',
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildMetricCard(
                icon: Icons.air_rounded,
                label: 'Wind Speed',
                value: '${weather.windSpeed.toStringAsFixed(2)} m/s',
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: <Widget>[
            Expanded(
              child: _buildMetricCard(
                icon: Icons.thermostat_outlined,
                label: 'Min Temp',
                value: '${weather.tempMin.round()}°C',
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildMetricCard(
                icon: Icons.device_thermostat_rounded,
                label: 'Max Temp',
                value: '${weather.tempMax.round()}°C',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, color: const Color(0xFF2196F3), size: 26),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

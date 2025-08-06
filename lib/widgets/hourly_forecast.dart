import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/weather_service.dart';
import '../widgets/weather_icon.dart';

class HourlyForecast extends StatelessWidget {
  final List<dynamic> forecastList;

  const HourlyForecast({
    super.key,
    required this.forecastList,
  });

  @override
  Widget build(BuildContext context) {
    // Take next 24 hours (8 items * 3 hours each)
    final hourlyForecasts = forecastList.take(8).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '24-Hour Forecast',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: hourlyForecasts.length,
            itemBuilder: (context, index) {
              final forecast = hourlyForecasts[index];
              return _buildHourlyForecastItem(forecast);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHourlyForecastItem(dynamic forecast) {
    final date = DateTime.fromMillisecondsSinceEpoch(forecast['dt'] * 1000);
    final hour = DateFormat('HH:mm').format(date);
    final temp = forecast['main']['temp'];
    final iconCode = forecast['weather'][0]['icon'];

    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            hour,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          WeatherIcon(iconCode: iconCode, size: 32),
          const SizedBox(height: 8),
          Text(
            WeatherService.formatTemperature(temp),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
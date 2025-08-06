import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/weather_service.dart';
import '../widgets/weather_icon.dart';

class DailyForecast extends StatelessWidget {
  final List<dynamic> forecastList;

  const DailyForecast({
    super.key,
    required this.forecastList,
  });

  @override
  Widget build(BuildContext context) {
    // Group forecasts by day and take first forecast of each day
    final dailyForecasts = <String, dynamic>{};
    for (final forecast in forecastList) {
      final date = DateTime.fromMillisecondsSinceEpoch(forecast['dt'] * 1000);
      final dateKey = DateFormat('yyyy-MM-dd').format(date);
      
      if (!dailyForecasts.containsKey(dateKey)) {
        dailyForecasts[dateKey] = forecast;
      }
    }

    final dailyForecastList = dailyForecasts.values.take(7).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '7-Day Forecast',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ...dailyForecastList.map((forecast) => _buildDailyForecastItem(forecast)),
      ],
    );
  }

  Widget _buildDailyForecastItem(dynamic forecast) {
    final date = DateTime.fromMillisecondsSinceEpoch(forecast['dt'] * 1000);
    final dayName = DateFormat('EEEE').format(date);
    final tempMin = forecast['main']['temp_min'];
    final tempMax = forecast['main']['temp_max'];
    final iconCode = forecast['weather'][0]['icon'];
    final description = forecast['weather'][0]['description'];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              dayName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          WeatherIcon(iconCode: iconCode, size: 40),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: Text(
              description,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '${WeatherService.formatTemperature(tempMax)} / ${WeatherService.formatTemperature(tempMin)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
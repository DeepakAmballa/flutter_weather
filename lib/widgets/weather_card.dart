import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/weather_service.dart';

class WeatherCard extends StatelessWidget {
  final Map<String, dynamic> forecast;

  const WeatherCard({
    super.key,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    final temp = forecast['main']['temp'];
    final iconCode = forecast['weather'][0]['icon'];
    final dateTime = DateTime.fromMillisecondsSinceEpoch(
      forecast['dt'] * 1000,
    );
    final dayName = DateFormat('E').format(dateTime);

    return Container(
      width: 90, // Increased width
      height: 130, // Fixed height
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        mainAxisSize: MainAxisSize.max, // Changed to max to fill available space
        children: [
          Text(
            dayName,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          Image.network(
            WeatherService.getWeatherIconUrl(iconCode),
            height: 35,
            width: 35,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.cloud,
                color: Colors.white70,
                size: 35,
              );
            },
          ),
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
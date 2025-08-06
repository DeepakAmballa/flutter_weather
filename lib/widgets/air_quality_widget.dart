import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../constants/colors.dart';

class AirQualityWidget extends StatelessWidget {
  final Map<String, dynamic> airQualityData;
  final double? uvIndex;

  const AirQualityWidget({
    super.key,
    required this.airQualityData,
    this.uvIndex,
  });

  Color _getAirQualityColor(int aqi) {
    switch (aqi) {
      case 1:
        return AppColors.aqiGood;
      case 2:
        return AppColors.aqiFair;
      case 3:
        return AppColors.aqiModerate;
      case 4:
        return AppColors.aqiPoor;
      case 5:
        return AppColors.aqiVeryPoor;
      default:
        return AppColors.aqiModerate;
    }
  }

  String _getUVDescription(double uv) {
    if (uv <= 2) return 'Low';
    if (uv <= 5) return 'Moderate';
    if (uv <= 7) return 'High';
    if (uv <= 10) return 'Very High';
    return 'Extreme';
  }

  @override
  Widget build(BuildContext context) {
    final aqi = airQualityData['list'][0]['main']['aqi'];
    final aqiDescription = WeatherService.getAirQualityDescription(aqi);
    final aqiColor = _getAirQualityColor(aqi);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Air Quality & UV Index',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: aqiColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Air Quality',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$aqi - $aqiDescription',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              if (uvIndex != null)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'UV Index',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${uvIndex!.toInt()} ${_getUVDescription(uvIndex!)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

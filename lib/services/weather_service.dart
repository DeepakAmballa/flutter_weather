import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  static const String _apiKey = '03cbc3963ad79bf308689c3915d0a56c';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  // Get current weather data
  static Future<Map<String, dynamic>?> getCurrentWeather(String city) async {
    try {
      final url = '$_baseUrl/weather?q=$city&appid=$_apiKey&units=metric';
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching current weather: $e');
      return null;
    }
  }

  // Get 7-day forecast data
  static Future<Map<String, dynamic>?> getForecast(String city) async {
    try {
      final url = '$_baseUrl/forecast?q=$city&appid=$_apiKey&units=metric';
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching forecast: $e');
      return null;
    }
  }

  // Get air quality data
  static Future<Map<String, dynamic>?> getAirQuality(double lat, double lon) async {
    try {
      final url = '$_baseUrl/air_pollution?lat=$lat&lon=$lon&appid=$_apiKey';
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching air quality: $e');
      return null;
    }
  }

  // Get UV Index data
  static Future<Map<String, dynamic>?> getUVIndex(double lat, double lon) async {
    try {
      final url = '$_baseUrl/uvi?lat=$lat&lon=$lon&appid=$_apiKey';
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching UV index: $e');
      return null;
    }
  }

  // Helper method to get weather icon URL
  static String getWeatherIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }

  // Helper method to format temperature
  static String formatTemperature(double temp) {
    return '${temp.round()}°';
  }

  // Helper method to get air quality description
  static String getAirQualityDescription(int aqi) {
    switch (aqi) {
      case 1:
        return 'Good';
      case 2:
        return 'Fair';
      case 3:
        return 'Moderate';
      case 4:
        return 'Poor';
      case 5:
        return 'Very Poor';
      default:
        return 'Unknown';
    }
  }
}

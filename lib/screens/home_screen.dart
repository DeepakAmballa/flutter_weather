import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/weather_service.dart';
import '../constants/colors.dart';
import '../widgets/weather_card.dart';
import '../widgets/air_quality_widget.dart';
import '../widgets/sunrise_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String city = 'Hyderabad';
  Map<String, dynamic>? currentWeather;
  Map<String, dynamic>? forecastData;
  Map<String, dynamic>? airQualityData;
  double? uvIndex;
  bool isLoading = true;
  String errorMessage = '';
  
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadWeatherData();
  }

  Future<void> _loadWeatherData() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      // Get current weather
      final weather = await WeatherService.getCurrentWeather(city);
      if (weather != null) {
        currentWeather = weather;
        
        // Get coordinates for air quality and UV index
        final lat = weather['coord']['lat'];
        final lon = weather['coord']['lon'];
        
        // Get forecast data
        final forecast = await WeatherService.getForecast(city);
        if (forecast != null) {
          forecastData = forecast;
        }
        
        // Get air quality data
        final airQuality = await WeatherService.getAirQuality(lat, lon);
        if (airQuality != null) {
          airQualityData = airQuality;
        }
        
        // Get UV index data
        final uvData = await WeatherService.getUVIndex(lat, lon);
        if (uvData != null) {
          uvIndex = uvData['value']?.toDouble();
        }
        
        setState(() {
          city = weather['name'];
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'City not found. Please try again.';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load weather data. Check your connection.';
        isLoading = false;
      });
    }
  }

  void _searchCity() {
    final searchText = _searchController.text.trim();
    if (searchText.isNotEmpty) {
      setState(() {
        city = searchText;
      });
      _loadWeatherData();
      _searchController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: SafeArea(
          child: isLoading
              ? const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                )
              : errorMessage.isNotEmpty
                  ? _buildErrorView()
                  : _buildWeatherView(),
        ),
      ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.white70,
          ),
          const SizedBox(height: 16),
          Text(
            errorMessage,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primaryPurple,
            ),
            onPressed: _loadWeatherData,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherView() {
    if (currentWeather == null) return const SizedBox();

    final temp = currentWeather!['main']['temp'];
    final description = currentWeather!['weather'][0]['description'];
    final iconCode = currentWeather!['weather'][0]['icon'];
    final feelsLike = currentWeather!['main']['feels_like'];
    final humidity = currentWeather!['main']['humidity'];
    final pressure = currentWeather!['main']['pressure'];
    final windSpeed = currentWeather!['wind']['speed'];

    return RefreshIndicator(
      onRefresh: _loadWeatherData,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            _buildSearchBar(),
            const SizedBox(height: 30),

            // Current Weather Card
            _buildCurrentWeatherCard(temp, description, iconCode, feelsLike),
            const SizedBox(height: 30),

            // Weather Details
            _buildWeatherDetails(humidity, pressure, windSpeed),
            const SizedBox(height: 30),

            // Air Quality Widget
            if (airQualityData != null)
              AirQualityWidget(
                airQualityData: airQualityData!,
                uvIndex: uvIndex,
              ),
            const SizedBox(height: 30),

            // Sunrise/Sunset Widget
            SunriseWidget(
              sunrise: currentWeather!['sys']['sunrise'],
              sunset: currentWeather!['sys']['sunset'],
            ),
            const SizedBox(height: 30),

            // 5-Day Forecast
            if (forecastData != null) _buildForecastSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search city...',
          hintStyle: const TextStyle(color: Colors.white70),
          prefixIcon: const Icon(Icons.search, color: Colors.white70),
          suffixIcon: IconButton(
            icon: const Icon(Icons.send, color: Colors.white70),
            onPressed: _searchCity,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
        onSubmitted: (_) => _searchCity(),
      ),
    );
  }

  Widget _buildCurrentWeatherCard(double temp, String description, String iconCode, double feelsLike) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text(
            city,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            DateFormat('EEEE, MMM d').format(DateTime.now()),
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 20),
          Image.network(
            WeatherService.getWeatherIconUrl(iconCode),
            height: 100,
            width: 100,
          ),
          const SizedBox(height: 10),
          Text(
            WeatherService.formatTemperature(temp),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 64,
              fontWeight: FontWeight.w300,
            ),
          ),
          Text(
            description.toUpperCase(),
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Feels like ${WeatherService.formatTemperature(feelsLike)}',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherDetails(int humidity, int pressure, double windSpeed) {
    return Row(
      children: [
        Expanded(
          child: _buildDetailCard('Humidity', '$humidity%', Icons.water_drop),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _buildDetailCard('Pressure', '${pressure}hPa', Icons.speed),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _buildDetailCard('Wind', '${windSpeed}m/s', Icons.air),
        ),
      ],
    );
  }

  Widget _buildDetailCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white70, size: 24),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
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

  Widget _buildForecastSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '5-Day Forecast',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 170, // Further increased to ensure no overflow
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) {
              final forecast = forecastData!['list'][index * 8]; // Every 8th item (24 hours)
              return WeatherCard(forecast: forecast);
            },
          ),
        ),
      ],
    );
  }
}

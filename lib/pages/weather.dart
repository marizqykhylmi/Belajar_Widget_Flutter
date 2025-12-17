import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:widget_dasar/models/weather_models.dart';
import 'package:widget_dasar/services/weather_services.dart';
import 'package:widget_dasar/widgets/info_card.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  
  Weather? _weather;
  bool _isLoading = false;

  Future<void> _getWeather(String city) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final service = WeatherService(
        apiKey: "994f7d24db0537a54f5bcf6c16c4ff88",
      );

      final weather = await service.fetchWeather(city);

      setState(() {
        _weather = weather;
      });
    } catch (e) {
      setState(() {
        _weather = null;
      });
      debugPrint("Error: $e");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _getWeatherAnimation() {
    if (_weather == null) {
      return "assets/icons/sunny.json";
    }

    final main = _weather!.mainCondition.toLowerCase();

    switch (main) {
      case 'clear':
        return "assets/icons/sunny.json";
      case 'clouds':
        return "assets/icons/cloudy.json";
      case 'snow':
        return "assets/icons/snowy.json";
      case 'rain':
        return "assets/icons/rainy.json";
      case 'thunderstorm':
        return "assets/icons/storm.json";
      case 'fog':
      case 'mist':
      case 'haze':
        return "assets/icons/foggy.json";
      default:
        return "assets/icons/sunny.json";
    }
  }

  LinearGradient getBackgroundGradient() {
      final condition = _weather?.mainCondition.toLowerCase();
      switch (condition) {
        case "clear":
          return const LinearGradient(
            colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );
        case "clouds":
          return LinearGradient(
            colors: [Colors.blueGrey.shade300, Colors.blueGrey.shade100],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );
        case "rain":
          return LinearGradient(
            colors: [Colors.indigo.shade800, Colors.blueGrey.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );
        case "thunderstorm":
          return const LinearGradient(
            colors: [Color(0xFF373B44), Color(0xFF4286f4)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );
        case "snow":
          return const LinearGradient(
            colors: [Colors.white, Colors.blueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );
        case "mist":
        case "fog":
        case "haze":
          return LinearGradient(
            colors: [Colors.grey.shade400, Colors.grey.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );
        default:
          return const LinearGradient(
            colors: [Colors.grey, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );
      }
    }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Container(
        decoration: BoxDecoration(
          gradient: getBackgroundGradient(),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Search bar
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextField(
                      onSubmitted: (value) {
                        if (value.isNotEmpty) {
                          _getWeather(value);
                        }
                      },
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search,
                            color: Colors.grey[600], size: 26),
                        hintText: "Search Your Location...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
        
                  const SizedBox(height: 30),
        
                  Text(
                    _weather?.cityName ?? "Location not defined",
                    style: GoogleFonts.poppins(
                      fontSize: 35,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
        
                  const SizedBox(height: 10),
        
                  SizedBox(
                    height: 220,
                    width: 220,
                    child: Lottie.asset(_getWeatherAnimation()),
                  ),
        
                  const SizedBox(height: 10),
        
                  Text(
                    "${_weather?.temperature.round() ?? "--"}°C",
                    style: GoogleFonts.poppins(
                      fontSize: 60,
                      height: 1,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
        
                  const SizedBox(height: 10),
        
                  Text(
                    _weather?.mainCondition ?? "--",
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
        
                  const SizedBox(height: 20),
        
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InfoCardPage(
                        icon: Icons.water_drop,
                        textLabel: "Humidity",
                        textValue:
                            _weather != null ? "${_weather!.humidity}%" : "--",
                        iconColor: Colors.blue,
                      ),
                      InfoCardPage(
                        icon: Icons.air,
                        textLabel: "Wind",
                        textValue: _weather != null
                            ? "${_weather!.windSpeed} km/h"
                            : "--",
                        iconColor: Colors.green,
                      ),
                      InfoCardPage(
                        icon: Icons.thermostat,
                        textLabel: "Feels Like",
                        textValue: _weather != null
                            ? "${_weather!.feelsLike.round()}°C"
                            : "--",
                        iconColor: Colors.brown,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

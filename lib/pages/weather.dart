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


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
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
                  child: Lottie.asset("assets/icons/sunny.json"),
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
                  _weather?.mainCondition ?? "—",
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
    );
  }
}

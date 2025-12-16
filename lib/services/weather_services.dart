import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:widget_dasar/models/weather_models.dart';

class WeatherService {
  final String apiKey;
  final String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  WeatherService({required this.apiKey});

  Future<Weather> fetchWeather(String city) async {
    try {
      final url = Uri.parse(
        '$baseUrl?q=${Uri.encodeComponent(city)}&appid=$apiKey&units=metric',
      );

      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        return Weather.fromJson(data);
      } else {
        throw Exception(
          'Gagal mengambil data cuaca (${resp.statusCode})',
        );  
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}

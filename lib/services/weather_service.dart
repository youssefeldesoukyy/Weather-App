import 'package:http/http.dart' as http;
import 'dart:convert';

class WeatherService {
  static const String _apiKey = 'ef23f5a3939f465c8fd140737261506';
  static const String _baseUrl = 'https://api.weatherapi.com/v1';

  // Current weather
  Future<Map<String, dynamic>> getCurrentWeather(String city) async {
    final url = Uri.parse('$_baseUrl/current.json?key=$_apiKey&q=$city&aqi=no');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load weather');
    }
  }

  // Forecast (3 days)
  Future<Map<String, dynamic>> getForecast(String city) async {
    final url = Uri.parse('$_baseUrl/forecast.json?key=$_apiKey&q=$city&days=3&aqi=no');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load forecast');
    }
  }
}
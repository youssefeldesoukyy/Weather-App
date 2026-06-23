import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _weatherService = WeatherService();

  WeatherModel? currentWeather;
  List<ForecastDay> forecast = [];
  bool isLoading = false;
  String? error;

  Future<void> fetchWeather(String city) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final data = await _weatherService.getForecast(city);

      currentWeather = WeatherModel.fromJson(data);
      forecast = (data['forecast']['forecastday'] as List)
          .map((day) => ForecastDay.fromJson(day))
          .toList();
    } catch (e) {
      error = 'Could not load weather. Check city name or connection.';
      currentWeather = null;
      forecast = [];
    }

    isLoading = false;
    notifyListeners();
  }

  void clearError() {
    error = null;
    notifyListeners();
  }
}
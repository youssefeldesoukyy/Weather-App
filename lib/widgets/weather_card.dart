import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context) {
    final weather = context.watch<WeatherProvider>().currentWeather!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Weather icon from API
        Image.network(
          weather.iconUrl,
          width: 80,
          height: 80,
        ),

        const SizedBox(height: 20),

        Text(
          '${weather.tempC.round()}°',
          style: const TextStyle(
            fontSize: 64,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          weather.condition,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white70,
          ),
        ),

        const SizedBox(height: 10),

        // Extra details row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.water_drop, color: Colors.white70, size: 16),
            const SizedBox(width: 4),
            Text('${weather.humidity}%',
                style: const TextStyle(color: Colors.white70)),
            const SizedBox(width: 16),
            const Icon(Icons.air, color: Colors.white70, size: 16),
            const SizedBox(width: 4),
            Text('${weather.windKph} km/h',
                style: const TextStyle(color: Colors.white70)),
            const SizedBox(width: 16),
            const Icon(Icons.thermostat, color: Colors.white70, size: 16),
            const SizedBox(width: 4),
            Text('Feels ${weather.feelsLikeC.round()}°',
                style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'forecast_item.dart';

class ForecastPanel extends StatelessWidget {
  const ForecastPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final forecast = context.watch<WeatherProvider>().forecast;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Forecast",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: forecast.asMap().entries.map((entry) {
                final day = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: ForecastItem(
                    time: day.date,
                    temp: '${day.maxTemp.round()}°',
                    iconUrl: day.iconUrl,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
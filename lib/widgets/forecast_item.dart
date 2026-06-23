import 'package:flutter/material.dart';

class ForecastItem extends StatelessWidget {
  final String time;
  final String temp;
  final String iconUrl;

  const ForecastItem({
    super.key,
    required this.time,
    required this.temp,
    required this.iconUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withOpacity(0.10),
        border: Border.all(
          color: Colors.white.withOpacity(0.15),
        ),
      ),
      child: Column(
        children: [
          Text(
            time,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 10),

          Image.network(
            iconUrl,
            width: 32,
            height: 32,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.cloud,
              color: Colors.white,
              size: 24,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            temp,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_header.dart';
import '../widgets/weather_card.dart';
import '../widgets/forecast_panel.dart';
import '../widgets/bottom_nav.dart';
import 'city_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        context.read<WeatherProvider>().fetchWeather('Cairo'));
  }

  void _onNavTap(int index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CityScreen()),
      );
      return;
    }
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/bg.png',
              fit: BoxFit.fill,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),

                const WeatherHeader(),

                const SizedBox(height: 48),

                if (provider.isLoading)
                  const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  )
                else if (provider.error != null)
                  Expanded(
                    child: Center(
                      child: Text(
                        provider.error!,
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else if (provider.currentWeather != null) ...[
                    const WeatherCard(),
                    const SizedBox(height: 30),
                    const ForecastPanel(),
                    const Spacer(),
                  ],
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: BottomNav(
              currentIndex: _currentIndex,
              onTap: _onNavTap,
            ),
          ),
        ],
      ),
    );
  }
}
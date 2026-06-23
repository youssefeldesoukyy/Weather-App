class WeatherModel {
  final String city;
  final String country;
  final double tempC;
  final double feelsLikeC;
  final String condition;
  final String iconUrl;
  final int humidity;
  final double windKph;
  final bool isDay;

  WeatherModel({
    required this.city,
    required this.country,
    required this.tempC,
    required this.feelsLikeC,
    required this.condition,
    required this.iconUrl,
    required this.humidity,
    required this.windKph,
    required this.isDay,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json['location']['name'],
      country: json['location']['country'],
      tempC: json['current']['temp_c'].toDouble(),
      feelsLikeC: json['current']['feelslike_c'].toDouble(),
      condition: json['current']['condition']['text'],
      iconUrl: 'https:${json['current']['condition']['icon']}',
      humidity: json['current']['humidity'],
      windKph: json['current']['wind_kph'].toDouble(),
      isDay: json['current']['is_day'] == 1,
    );
  }
}
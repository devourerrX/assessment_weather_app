class WeatherModel {
  final String cityName;
  final double temperature;
  final String weatherStatus;
  final double latitude;
  final double longitude;
  final int humidity;
  final double windSpeed;
  final List<String> dates;
  final List<double> maxTemps;
  final List<double> minTemps;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.weatherStatus,
    required this.latitude,
    required this.longitude,
    required this.humidity,
    required this.windSpeed,
    required this.dates,
    required this.maxTemps,
    required this.minTemps,
  });
}
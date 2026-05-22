import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  Future<WeatherModel?> fetchWeather(String city) async {
    final geoUrl =
        'https://geocoding-api.open-meteo.com/v1/search?name=$city&count=1';

    final geoResponse = await http.get(Uri.parse(geoUrl));

    if (geoResponse.statusCode != 200) {
      return null;
    }

    final geoData = jsonDecode(geoResponse.body);

    if (geoData['results'] == null) {
      return null;
    }

    final cityData = geoData['results'][0];

    final double latitude = cityData['latitude'];
    final double longitude = cityData['longitude'];
    final String cityName = cityData['name'];

    final weatherUrl =
        'https://api.open-meteo.com/v1/forecast?latitude=$latitude&longitude=$longitude&current=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m&daily=temperature_2m_max,temperature_2m_min&timezone=auto';

    final weatherResponse = await http.get(Uri.parse(weatherUrl));

    if (weatherResponse.statusCode != 200) {
      return null;
    }

    final weatherData = jsonDecode(weatherResponse.body);

    final double temperature = weatherData['current']['temperature_2m'];
    final int humidity = weatherData['current']['relative_humidity_2m'];
    final double windSpeed = weatherData['current']['wind_speed_10m'];
    final int weatherCode = weatherData['current']['weather_code'];

    final List<String> dates =
        List<String>.from(weatherData['daily']['time']);

    final List<double> maxTemps =
        List<double>.from(weatherData['daily']['temperature_2m_max']);

    final List<double> minTemps =
        List<double>.from(weatherData['daily']['temperature_2m_min']);

    return WeatherModel(
      cityName: cityName,
      temperature: temperature,
      weatherStatus: getWeatherStatus(weatherCode),
      latitude: latitude,
      longitude: longitude,
      humidity: humidity,
      windSpeed: windSpeed,
      dates: dates,
      maxTemps: maxTemps,
      minTemps: minTemps,
    );
  }

  String getWeatherStatus(int code) {
    if (code == 0) {
      return "Clear";
    } else if (code >= 1 && code <= 3) {
      return "Cloudy";
    } else if (code >= 45 && code <= 48) {
      return "Foggy";
    } else if (code >= 51 && code <= 67) {
      return "Rainy";
    } else if (code >= 71 && code <= 77) {
      return "Snowy";
    } else if (code >= 80 && code <= 82) {
      return "Showers";
    } else if (code >= 95) {
      return "Thunderstorm";
    } else {
      return "Unknown";
    }
  }
}
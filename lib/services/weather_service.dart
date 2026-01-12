import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  static const String apiKey = '90cb82bf727cf58ec197e11320d637b6';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {
      // Step 1: Construct the Complete API URL correctly
      // REMOVED the extra '&' and added '$' before cityName
      final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

      // Step 2: Make the http get request
      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      // Step 3: Check HTTP response status
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      }
      else if (response.statusCode == 404) {
        throw Exception('City not found, please check the spelling');
      }
      else {
        // This will now show you the exact error body from the API
        throw Exception(
            'Failed to load Weather, status: ${response.statusCode}, body: ${response.body}');
      }
    }
    catch (e) {
      throw Exception('Error fetching Weather: $e');
    }
  }
}

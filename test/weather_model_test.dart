import 'package:flutter_test/flutter_test.dart';
// Adjust this import path if your project name is different
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Test', () {
    test('should return a valid Weather object from OpenWeatherMap JSON', () {
      // 1. Arrange: Realistic Manila Sample from OpenWeatherMap API
      final Map<String, dynamic> jsonMap = {
        "coord": {"lon": 120.9822, "lat": 14.6042},
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "main": {
          "temp": 31.95,
          "feels_like": 38.95,
          "temp_min": 31.06,
          "temp_max": 32.91,
          "pressure": 1008,
          "humidity": 66,
        },
        "wind": {"speed": 4.63, "deg": 70},
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson method
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert: Check if properties match the JSON values correctly
      expect(weather.city, 'Manila');
      expect(weather.temperature, 31.95);

      // 'main' in the JSON 'weather' array is usually mapped to description or condition
      expect(weather.description, 'Clouds');

      // CORRECTED: Humidity is an int (66) in the JSON
      expect(weather.humidity, 66);

      // CORRECTED: windSpeed is a double (4.63) in the JSON
      expect(weather.windSpeed, 4.63);
    });

    test('should throw an error or handle nulls when JSON is incomplete', () {
      // Providing a JSON missing the 'main' key which contains temperature/humidity
      final Map<String, dynamic> incompleteJson = {
        "name": "Manila",
      };

      expect(
            () => Weather.fromJson(incompleteJson),
        throwsA(anything), // Using anything because the specific error depends on your model's implementation
        reason: "The fromJson should fail if required keys are missing",
      );
    });
  });
}
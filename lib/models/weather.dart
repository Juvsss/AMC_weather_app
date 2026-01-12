class Weather {
  // Properties (fields) that holds weather data
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather({
    // Constructor: initialize all fields
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
});

  // Special constructor that creates a weather object from JSON MAP
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
        city: json['name'] ?? 'Unknown', // get 'name' from JSON if NULL use 'Unknown'
        temperature: (json['main']['temp'] ?? 0).toDouble(), // Extract temperature converted to double type
        description: json['weather'][0]['main'] ?? 'unknown',
        humidity: json['main']['humidity'] ?? 0,
        windSpeed: (json['wind']['speed'] ?? 0).toDouble(),
    );
  }
}
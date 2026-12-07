class WeatherModel {
  final double latitude;
  final double longitude;
  final String temperatureUnit;
  final double temperature;

  new({required this.latitude,
    required this.longitude,
    required this.temperatureUnit, required this.temperature});

  factory WeatherModel.fromJson(Map<String,dynamic> json){
    return WeatherModel(
        latitude: json['latitude'].toDouble(),
        longitude: json['longitude'].toDouble(),
        temperatureUnit: json['current_weather_units']['temperature'],
        temperature: json['current_weather']['temperature']);
  }
}

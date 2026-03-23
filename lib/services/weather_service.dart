import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherModel {
  final String cityName;
  final double temp;
  final String condition;

  WeatherModel({
    required this.cityName,
    required this.temp,
    required this.condition,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['location']['name'],
      temp: json['current']['temp_c'],
      condition: json['current']['condition']['text'],
    );
  }
}

class WeatherService {
  String baseUrl = "http://api.weatherapi.com/v1";
  String apiKey = "a695e201ee2c4c419b2120327262203";

  Future<WeatherModel> getWeather({required String cityName}) async {
    Uri url = Uri.parse(
        "$baseUrl/current.json?key=$apiKey&q=$cityName&aqi=no");

    http.Response response = await http.get(url);

    Map<String, dynamic> data = jsonDecode(response.body);

    return WeatherModel.fromJson(data);
  }
}
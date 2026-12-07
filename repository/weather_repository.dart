

import 'package:dio/dio.dart';
import 'package:flutter_month_p4/data/models/city_model.dart';
import 'package:flutter_month_p4/data/models/weather_model.dart';

class WeatherRepository {
  final Dio _dio = Dio();

  Future<List<CityModel>> seacrhCity(String name) async{
    final Response response = await _dio.get(
      'https://nominatim.openstreetmap.org/search',
      queryParameters: {
        "q": name,
        "format":"json"
      },
      options: Options(headers: {
        "User-Agent":"Flutter09"
      })
    );
    List<dynamic> listJson = response.data;
    List<CityModel> listCity = [];
    listJson.forEach((json){
      listCity.add(CityModel.fromJson(json));
    });
    return listCity;
  }

  Future<WeatherModel> getTemperature(String lat, String lon) async{
    final Response response = await _dio.get(
        'https://api.open-meteo.com/v1/forecast',
        queryParameters: {
          'latitude': lat,
          'longitude': lon,
          'current_weather': true
        }
    );
    return WeatherModel.fromJson(response.data);
  }
}
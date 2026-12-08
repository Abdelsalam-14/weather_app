import 'package:dio/dio.dart';
import 'package:weather/models/weather_model.dart';

class WeatherService {
  final String baseurl = 'http://api.weatherapi.com/v1';
  final String apikey = 'a0b794fab148436a809123132260312';
  final Dio dio;
  WeatherService(this.dio);
  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    try {
      Response response = await dio.get(
        '$baseurl/forecast.json?key=$apikey&q=$cityName&days=1',
      );
      WeatherModel weatherModel = WeatherModel.fromjson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errMessage = e.response?.data["error"]["message"] ?? "dd";
      throw Exception(errMessage);
    }
  }
}

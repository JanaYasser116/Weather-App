import 'package:dio/dio.dart';
import 'package:weather_app/Model/weather_model.dart';

class WeatherApi {
  Dio dio = Dio();

  Future<WeatherModel> fetchWeather({required String cityName}) async {
    var response = await dio.get(
      "https://api.openweathermap.org/data/2.5/weather",
      queryParameters: {
        "q": cityName,
        "appid": "de4b84affc95dfb63717841ba8658bd2",
        "units": "metric",
      },
    );

    if (response.statusCode == 200) {
      final weather = WeatherModel.fromJson(response.data);
      return weather;
    } else {
      throw Exception("Failed to load weather");
    }
  }
}

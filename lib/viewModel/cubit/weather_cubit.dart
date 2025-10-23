import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:weather_app/Model/weather_model.dart';
import 'package:weather_app/services/weather_api.dart';

part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitial());
  final weatherApi = WeatherApi();
  Future<void> getdata({required String cityName}) async {
    emit(weatherLoading());
    try{
      final weather = await weatherApi.fetchWeather(cityName: cityName);
emit(weatherSuccess(weather as WeatherModel)); // الآن success هو WeatherModel

    }
    catch(e){
      emit(weatherError("failed to load weather $e"));
    }
  }
}

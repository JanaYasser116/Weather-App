part of 'weather_cubit.dart';

@immutable
sealed class WeatherState {}

final class WeatherInitial extends WeatherState {}

class weatherLoading extends WeatherState {}

class weatherSuccess extends WeatherState {
  final WeatherModel success;
  weatherSuccess(this.success);
}

class weatherError extends WeatherState {
  final String errorMsg;
  weatherError(this.errorMsg);
}

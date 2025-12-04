import 'package:creativa_weather/features/details/model/detail_model.dart';

abstract class WeatherState {}

class WeatherInitial extends WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherSuccess extends WeatherState {
  final WeatherResponse data;

  WeatherSuccess(this.data);
}

class WeatherError extends WeatherState {
  final String message;

  WeatherError(this.message);
}

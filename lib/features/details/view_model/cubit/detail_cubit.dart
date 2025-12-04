import 'package:bloc/bloc.dart';
import 'package:creativa_weather/features/details/model/detail_model.dart';
import 'package:creativa_weather/features/details/view_model/cubit/detail_state.dart';
import 'package:dio/dio.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitial());

  final Dio _dio = Dio();

  Future<void> getWeather() async {
    emit(WeatherLoading());

    final String url =
        "https://api.open-meteo.com/v1/forecast?latitude=52.52&longitude=13.41&daily=sunrise,sunset,daylight_duration,sunshine_duration,temperature_2m_max,temperature_2m_min&hourly=temperature_2m,relative_humidity_2m,rain,apparent_temperature,precipitation_probability,precipitation&current=temperature_2m,is_day,rain";

    try {
      final response = await _dio.get(url);

      final data = WeatherResponse.fromJson(response.data);

      emit(WeatherSuccess(data));
    } catch (e) {
      emit(WeatherError(e.toString()));
    }
  }
}

import 'package:creativa_weather/core/helper/dio_helper.dart';
import 'package:creativa_weather/features/home/model/home_model/home_model.dart';
import 'package:creativa_weather/features/home/view_model/home_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeLoading()) {
    getWeatherData();
  }
  Dio dio = Dio();
  getWeatherData() async {
    try {
      var res = await DioHelper.dioGet(
        "https://api.open-meteo.com/v1/forecast?latitude=52.52&longitude=13.41&daily=sunrise,sunset,daylight_duration,sunshine_duration,temperature_2m_max,temperature_2m_min&hourly=temperature_2m,relative_humidity_2m,rain,apparent_temperature,precipitation_probability,precipitation&current=temperature_2m,is_day,rain",
      );
      if (res.containsKey("error_message")) {
        emit(HomeFailure(error: res["error_message"]));
      } else {
        try {
          HomeModel data = HomeModel.fromJson(res);
          emit(HomeSuccess(data: data));
        } catch (e) {
          emit(HomeFailure(error: "Parsing error: $e"));
        }
      }
    } on Exception catch (e) {
      emit(HomeFailure(error: e.toString()));
    }
  }
}

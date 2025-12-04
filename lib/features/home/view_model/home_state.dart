import 'package:creativa_weather/features/home/model/home_model/home_model.dart';

abstract class HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final HomeModel data;

  HomeSuccess({required this.data});
}

class HomeFailure extends HomeState {
  final String error;

  HomeFailure({required this.error});
}

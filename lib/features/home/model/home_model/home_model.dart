class HomeModel {
  final double currentTemp;
  final double maxTemp;
  final double minTemp;
  final List<HourModel> hour;

  HomeModel({
    required this.currentTemp,
    required this.maxTemp,
    required this.minTemp,
    required this.hour,
  });

  factory HomeModel.fromJson(Map json) {
    List hoursTemp = json['hourly']['temperature_2m'];
    List<HourModel> hours = [];
    for (int i = 0; i < 24; i++) {
      hours.add(HourModel(time: json['hourly']['time'][i], temp: hoursTemp[i]));
    }
    return HomeModel(
      currentTemp: json['current']['temperature_2m'],
      maxTemp: json['daily']['temperature_2m_max'][0],
      minTemp: json['daily']['temperature_2m_min'][0],
      hour: hours,
    );
  }
}

class HourModel {
  final String time;
  final double temp;

  HourModel({required this.time, required this.temp});
}

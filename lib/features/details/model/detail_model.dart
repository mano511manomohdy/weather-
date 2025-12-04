import 'dart:convert';

WeatherResponse weatherResponseFromJson(String str) =>
    WeatherResponse.fromJson(json.decode(str));

class WeatherResponse {
  final double latitude;
  final double longitude;
  final double elevation;
  final String timezone;
  final String timezoneAbbreviation;

  final CurrentUnits currentUnits;
  final Current current;

  final HourlyUnits hourlyUnits;
  final Hourly hourly;

  final DailyUnits dailyUnits;
  final Daily daily;

  WeatherResponse({
    required this.latitude,
    required this.longitude,
    required this.elevation,
    required this.timezone,
    required this.timezoneAbbreviation,
    required this.currentUnits,
    required this.current,
    required this.hourlyUnits,
    required this.hourly,
    required this.dailyUnits,
    required this.daily,
  });

  factory WeatherResponse.fromJson(Map<String, dynamic> json) =>
      WeatherResponse(
        latitude: json["latitude"]?.toDouble() ?? 0.0,
        longitude: json["longitude"]?.toDouble() ?? 0.0,
        elevation: json["elevation"]?.toDouble() ?? 0.0,
        timezone: json["timezone"] ?? "",
        timezoneAbbreviation: json["timezone_abbreviation"] ?? "",
        currentUnits: CurrentUnits.fromJson(json["current_units"]),
        current: Current.fromJson(json["current"]),
        hourlyUnits: HourlyUnits.fromJson(json["hourly_units"]),
        hourly: Hourly.fromJson(json["hourly"]),
        dailyUnits: DailyUnits.fromJson(json["daily_units"]),
        daily: Daily.fromJson(json["daily"]),
      );
}

// ---------------------- CURRENT UNITS ------------------------

class CurrentUnits {
  final String time;
  final String interval;
  final String temperature2m;
  final String isDay;
  final String rain;

  CurrentUnits({
    required this.time,
    required this.interval,
    required this.temperature2m,
    required this.isDay,
    required this.rain,
  });

  factory CurrentUnits.fromJson(Map<String, dynamic> json) => CurrentUnits(
    time: json["time"] ?? "",
    interval: json["interval"]?.toString() ?? "",
    temperature2m: json["temperature_2m"] ?? "",
    isDay: json["is_day"] ?? "",
    rain: json["rain"] ?? "",
  );
}

// ---------------------- CURRENT DATA ------------------------

class Current {
  final String time;
  final int interval;
  final double temperature2m;
  final int isDay;
  final double rain;

  Current({
    required this.time,
    required this.interval,
    required this.temperature2m,
    required this.isDay,
    required this.rain,
  });

  factory Current.fromJson(Map<String, dynamic> json) => Current(
    time: json["time"] ?? "",
    interval: json["interval"] ?? 0,
    temperature2m: json["temperature_2m"]?.toDouble() ?? 0.0,
    isDay: json["is_day"] ?? 0,
    rain: json["rain"]?.toDouble() ?? 0.0,
  );
}

// ---------------------- HOURLY UNITS ------------------------

class HourlyUnits {
  final String time;
  final String temperature2m;
  final String relativeHumidity2m;
  final String rain;
  final String apparentTemperature;
  final String precipitationProbability;
  final String precipitation;

  HourlyUnits({
    required this.time,
    required this.temperature2m,
    required this.relativeHumidity2m,
    required this.rain,
    required this.apparentTemperature,
    required this.precipitationProbability,
    required this.precipitation,
  });

  factory HourlyUnits.fromJson(Map<String, dynamic> json) => HourlyUnits(
    time: json["time"] ?? "",
    temperature2m: json["temperature_2m"] ?? "",
    relativeHumidity2m: json["relative_humidity_2m"] ?? "",
    rain: json["rain"] ?? "",
    apparentTemperature: json["apparent_temperature"] ?? "",
    precipitationProbability: json["precipitation_probability"] ?? "",
    precipitation: json["precipitation"] ?? "",
  );
}

// ---------------------- HOURLY DATA ------------------------

class Hourly {
  final List<String> time;
  final List<double> temperature2m;
  final List<int> relativeHumidity2m;
  final List<double> rain;
  final List<double> apparentTemperature;

  Hourly({
    required this.time,
    required this.temperature2m,
    required this.relativeHumidity2m,
    required this.rain,
    required this.apparentTemperature,
  });

  factory Hourly.fromJson(Map<String, dynamic> json) => Hourly(
    time: List<String>.from(json["time"].map((x) => x)),
    temperature2m: List<double>.from(
      json["temperature_2m"].map((x) => x.toDouble()),
    ),
    relativeHumidity2m: List<int>.from(
      json["relative_humidity_2m"].map((x) => x),
    ),
    rain: List<double>.from(json["rain"].map((x) => x.toDouble())),
    apparentTemperature: List<double>.from(
      json["apparent_temperature"].map((x) => x.toDouble()),
    ),
  );
}

// ---------------------- DAILY UNITS ------------------------

class DailyUnits {
  final String time;
  final String sunrise;
  final String sunset;
  final String daylightDuration;
  final String sunshineDuration;
  final String temperature2mMax;
  final String temperature2mMin;

  DailyUnits({
    required this.time,
    required this.sunrise,
    required this.sunset,
    required this.daylightDuration,
    required this.sunshineDuration,
    required this.temperature2mMax,
    required this.temperature2mMin,
  });

  factory DailyUnits.fromJson(Map<String, dynamic> json) => DailyUnits(
    time: json["time"] ?? "",
    sunrise: json["sunrise"] ?? "",
    sunset: json["sunset"] ?? "",
    daylightDuration: json["daylight_duration"] ?? "",
    sunshineDuration: json["sunshine_duration"] ?? "",
    temperature2mMax: json["temperature_2m_max"] ?? "",
    temperature2mMin: json["temperature_2m_min"] ?? "",
  );
}

// ---------------------- DAILY DATA ------------------------

class Daily {
  final List<String> time;
  final List<String> sunrise;
  final List<String> sunset;
  final List<double> daylightDuration;
  final List<double> sunshineDuration;
  final List<double> temperature2mMax;
  final List<double> temperature2mMin;

  Daily({
    required this.time,
    required this.sunrise,
    required this.sunset,
    required this.daylightDuration,
    required this.sunshineDuration,
    required this.temperature2mMax,
    required this.temperature2mMin,
  });

  factory Daily.fromJson(Map<String, dynamic> json) => Daily(
    time: List<String>.from(json["time"]),
    sunrise: List<String>.from(json["sunrise"]),
    sunset: List<String>.from(json["sunset"]),
    daylightDuration: List<double>.from(
      json["daylight_duration"].map((x) => x.toDouble()),
    ),
    sunshineDuration: List<double>.from(
      json["sunshine_duration"].map((x) => x.toDouble()),
    ),
    temperature2mMax: List<double>.from(
      json["temperature_2m_max"].map((x) => x.toDouble()),
    ),
    temperature2mMin: List<double>.from(
      json["temperature_2m_min"].map((x) => x.toDouble()),
    ),
  );
}

String dayName(String date) {
  final d = DateTime.parse(date);
  const names = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
  return names[d.weekday - 1];
}

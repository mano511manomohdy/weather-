import 'package:creativa_weather/features/details/model/detail_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../features/details/view_model/cubit/detail_cubit.dart';
import '../../../features/details/view_model/cubit/detail_state.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit()..getWeather(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            if (state is WeatherLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            if (state is WeatherError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }

            if (state is! WeatherSuccess) {
              return const SizedBox();
            }

            final data = state.data;

            final sunrise = data.daily.sunrise[0];
            final sunset = data.daily.sunset[0];

            final maxTemp = data.daily.temperature2mMax[0].toStringAsFixed(0);
            final minTemp = data.daily.temperature2mMin[0].toStringAsFixed(0);

            return Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF3A0CA3), Color(0xFF7209B7)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 16),

                      Column(
                        children: [
                          const Text(
                            "North America",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Max: $maxTemp°   Min: $minTemp°",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      const Align(
                        alignment: Alignment.center,
                        child: Text(
                          "7-Days Forecasts",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      SizedBox(
                        height: 140,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: data.daily.time.length,
                          itemBuilder: (context, index) {
                            return ForecastCard(
                              temp:
                                  "${data.daily.temperature2mMax[index].toStringAsFixed(0)}°",
                              day: dayName(data.daily.time[index]),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF9333EA), Color(0xFF6D28D9)],
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "AIR QUALITY",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "3 - Low Health Risk",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Align(
                              alignment: Alignment.centerRight,
                              child: Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SmallInfoCard(
                            title: "SUNRISE",
                            value: _formatTime(sunrise),
                            subtitle: "Sunset: ${_formatTime(sunset)}",
                          ),
                          const Gap(5),
                          const SmallInfoCard(
                            title: "UV INDEX",
                            value: "4",
                            subtitle: "Moderate",
                          ),
                        ],
                      ),

                      const Spacer(),

                      Container(
                        height: 40,
                        width: 55,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.menu, color: Colors.white),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

String _formatTime(String iso) {
  final date = DateTime.parse(iso);
  final hour = date.hour > 12 ? date.hour - 12 : date.hour;
  final suffix = date.hour >= 12 ? "PM" : "AM";
  final minute = date.minute.toString().padLeft(2, '0');
  return "$hour:$minute $suffix";
}

class ForecastCard extends StatelessWidget {
  final String temp;
  final String day;

  const ForecastCard({super.key, required this.temp, required this.day});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(temp, style: const TextStyle(color: Colors.white, fontSize: 20)),
          const SizedBox(height: 10),
          const Icon(Icons.cloud, color: Colors.white, size: 28),
          const SizedBox(height: 10),
          Text(
            day,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class SmallInfoCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;

  const SmallInfoCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white24,
        border: Border.all(color: Colors.white),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 22),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

import 'package:creativa_weather/features/details/view/detail_screen.dart';
import 'package:creativa_weather/features/home/view_model/home_cubit.dart';
import 'package:creativa_weather/features/home/view_model/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> hours = [
    {"temp": "19°C", "time": "15:00", "lottie": "assets/lottie/rain.json"},
    {
      "temp": "18°C",
      "time": "16:00",
      "lottie": "assets/lottie/partly_cloudy_rain.json",
    },
    {
      "temp": "18°C",
      "time": "17:00",
      "lottie": "assets/lottie/partly_cloudy_rain.json",
    },
    {
      "temp": "18°C",
      "time": "18:00",
      "lottie": "assets/lottie/partly_cloudy_rain.json",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is HomeSuccess) {
            //----------------------data coming from api----------------------------//
            var data = state.data;
            return Container(
              width: double.infinity,
              height: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF0F1633),
                    Color(0xFF7A2FA2),
                    Color(0xFFB043CA),
                  ],
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/image1.png",
                      width: 150,
                      height: 150,
                    ),
                    Text(
                      data.currentTemp.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Precipitations",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Max: ${data.maxTemp}°   Min:${data.minTemp}°",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Image.asset(
                      "assets/images/House.png",
                      fit: BoxFit.cover,
                      width: 150,
                      height: 150,
                    ),
                    Container(
                      height: 200,
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        gradient: LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: [
                            Color(0xFF0F1633),
                            Color(0xFF7A2FA2),
                            Color(0xFFB043CA),
                          ],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22.0,
                              vertical: 2,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  "Today",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  "July, 21",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Divider(color: Colors.grey, thickness: 1),

                          SizedBox(height: 10),

                          SizedBox(
                            height: 120,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: hours.length,
                              itemBuilder: (context, index) {
                                final item = hours[index];
                                return Container(
                                  margin: EdgeInsets.only(right: 14),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        item["temp"]!,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      SizedBox(height: 8),

                                      SizedBox(
                                        width: 40,
                                        height: 40,
                                        child: Image.asset(
                                          "assets/images/image1.png",
                                          fit: BoxFit.contain,
                                        ),
                                      ),

                                      SizedBox(height: 8),

                                      Text(
                                        item["time"]!,
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Center(
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => WeatherScreen(),
                            ),
                          );
                        },
                        icon: Icon(
                          Icons.location_on_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else if (state is HomeFailure) {
            return Center(child: Text(state.error));
          }
          return Container();
        },
      ),
    );
  }
}

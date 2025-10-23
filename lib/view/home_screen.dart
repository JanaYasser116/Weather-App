import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Model/weather_model.dart';
import 'package:weather_app/viewModel/cubit/weather_cubit.dart';
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final cityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Weather App",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        backgroundColor: Colors.blue.shade300,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.lightBlue.shade400,
              Colors.blue.shade200,
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                TextField(
                  controller: cityController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.8),
                    labelText: "Enter City Name",
                    labelStyle: TextStyle(color: Colors.blueGrey.shade700),
                    suffixIcon: IconButton(
                      onPressed: () {
                        final city = cityController.text.trim();
                        if (city.isNotEmpty) {
                          context
                              .read<WeatherCubit>()
                              .getdata(cityName: city);
                        }
                      },
                      icon: Icon(Icons.search, color: Colors.blueGrey.shade700),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: Center(
                    child: BlocBuilder<WeatherCubit, WeatherState>(
                      builder: (context, state) {
                        if (state is weatherLoading)
                          return CircularProgressIndicator(
                            color: Colors.white,
                          );
                        else if (state is weatherSuccess) {
                          final WeatherModel weather = state.success;
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                weather.cityName,
                                style: TextStyle(
                                  color: Colors.blueGrey.shade900,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 32,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Image.network(
                                "https://openweathermap.org/img/wn/${weather.icon}@4x.png",
                                width: 100,
                                height: 100,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "${weather.tempMax.toInt()}°C / ${weather.tempMin.toInt()}°C",
                                style: TextStyle(
                                  color: Colors.blueGrey.shade800,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                weather.description,
                                style: TextStyle(
                                  color: Colors.blueGrey.shade700,
                                  fontSize: 22,
                                ),
                              ),
                            ],
                          );
                        } else if (state is weatherError) {
                          return Text(
                            state.errorMsg,
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontSize: 18,
                            ),
                          );
                        } else {
                          return Container();
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

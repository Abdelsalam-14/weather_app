import 'package:flutter/material.dart';
import 'package:weather/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather/cubits/get_weather_cubit/get_weather_state.dart';
import 'package:weather/screen/search_view.dart';
import 'package:weather/screen/no_weather.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/widget/details_widget.dart';
import 'package:weather/widget/error.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 5),
          child: const Text('Weather App'),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 5),
            child: IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchView()),
                );
              },
            ),
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is NoWeatherState) {
            return NoWeatherView();
          } else if (state is GetWeatherState) {
            return DetailsWidget();
          } else {
            return CityNotFoundView();
          }
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prakriti/Ui/prakriti_ui.dart';
import 'package:prakriti/bloc/forecast_bloc.dart';
import 'package:prakriti/data/repository/ForecastRepo/weather_forecast_repository.dart';
import 'package:prakriti/data/service/forecast/weather_forecast_api_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async{
  await dotenv.load(fileName: ".env");
  final service = WeatherForecastApiService();
  final repository = WeatherForecastRepository(service: service);
  runApp(BlocProvider(
      create: ((context) {
        return ForecastBloc(repository: repository);
      }), child: MyApp(),
  ),
  );
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return PrakritiUi();
  }
}
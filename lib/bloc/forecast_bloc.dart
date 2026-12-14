import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prakriti/bloc/forecast_event.dart';
import 'package:prakriti/bloc/forecast_state.dart';
import 'package:prakriti/data/repository/ForecastRepo/weather_forecast_repository.dart';

class ForecastBloc extends Bloc<ForecastEvent,ForecastState>{
  final WeatherForecastRepository repository;
  ForecastBloc({required this.repository}) : super(ForecastState(status: WeatherStatus.initial, model: null, errorMessage: null)){
    on<GetWeatherDataEvent>((event , emit) async{

      if(event.city.isNotEmpty){
        try {
          emit(ForecastState(
              status: WeatherStatus.loading, model: null, errorMessage: null));
          final data = await repository.fetchForecastModel(event.city);
          emit(ForecastState(status: WeatherStatus.success, model: data, errorMessage: null));
        } catch (e) {
          emit(ForecastState(status: WeatherStatus.error, model: null, errorMessage: e.toString()));
        }
      } else {
        emit(ForecastState(status: WeatherStatus.error, model: null, errorMessage: "Enter City Name"));
      } if(event.city.contains(RegExp(r'[0-9]'))){
        emit(ForecastState(status: WeatherStatus.error, model: null, errorMessage: "Enter Correct City Name"));
      }
    });
  }
}
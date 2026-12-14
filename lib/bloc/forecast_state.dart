import 'package:equatable/equatable.dart';
import 'package:prakriti/data/model/ForecastModel/forecast_model.dart';

enum WeatherStatus{
  initial , loading , success , error,
}

class ForecastState extends Equatable{
  final WeatherStatus status;
  final ForecastModel? model;
  final String? errorMessage;
  const ForecastState({required this.status , required this.model , required this.errorMessage});
  @override
  // TODO: implement props
  List<Object?> get props => [status , model , errorMessage];

}
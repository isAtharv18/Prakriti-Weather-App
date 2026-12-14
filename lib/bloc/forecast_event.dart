abstract class ForecastEvent {}

class GetWeatherDataEvent extends ForecastEvent{
  final String city;
  GetWeatherDataEvent({required this.city});
}
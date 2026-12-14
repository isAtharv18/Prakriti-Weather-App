import 'package:prakriti/data/model/ForecastModel/forecast_model.dart';
import 'package:prakriti/data/service/forecast/weather_forecast_api_service.dart';

class WeatherForecastRepository {
  final WeatherForecastApiService service;
  WeatherForecastRepository({required this.service});
  Future<ForecastModel> fetchForecastModel(String city) async{
    final data = await service.fetchForecastJson(city);
    return ForecastModel.fromJson(data);
  }
}

import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class WeatherForecastApiService {

  final String apiKey = dotenv.env['WEATHER_API_KEY']!;
  //final String apiKey="your_actual_api_key";
  Future<Map<String,dynamic>> fetchForecastJson(String city) async{
    final url = Uri.http("api.weatherapi.com","/v1/forecast.json",{"key":apiKey, "q":city, "days":"3",});
    final response = await http.get(url);
    if(response.statusCode==200){
      final data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception("Failed to Fetch Forecast Data");
    }
  }
}


//final String apiKey = "21bbd4b732fc416fb2c70325260312";
class ForecastModel {
  final String? cityName;
  final String? country;
  final String? localTime;
  final double? tempC;
  final double? feelsLikeC;
  final String? conditionText;
  final String? iconUrl;
  final int? humidity;
  final double? windKph;
  final List<DailyForecastModel>? days;
  final List<HourlyForecastModel>? todayHours;

  const ForecastModel({
    required this.cityName,
    required this.country,
    required this.localTime,
    required this.tempC,
    required this.feelsLikeC,
    required this.conditionText,
    required this.iconUrl,
    required this.humidity,
    required this.windKph,
    required this.days,
    required this.todayHours,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    final location = json['location'] as Map<String, dynamic>? ?? {};
    final current = json['current'] as Map<String, dynamic>? ?? {};
    final currentCondition =
        current['condition'] as Map<String, dynamic>? ?? {};

    final forecast = json['forecast'] as Map<String, dynamic>? ?? {};
    final forecastDayList = forecast['forecastday'] as List<dynamic>? ?? [];

    final days = forecastDayList
        .map((e) => DailyForecastModel.fromJson(e as Map<String, dynamic>))
        .toList();

    final firstDayMap = forecastDayList.isNotEmpty
        ? forecastDayList.first as Map<String, dynamic>
        : <String, dynamic>{};
    final todayHourList = firstDayMap['hour'] as List<dynamic>? ?? [];

    return ForecastModel(
      cityName: location['name'] as String? ?? 'Unknown',
      country: location['country'] as String? ?? '',
      localTime: location['localtime'] as String? ?? '',
      tempC: (current['temp_c'] as num?)?.toDouble() ?? 0.0,
      feelsLikeC: (current['feelslike_c'] as num?)?.toDouble() ?? 0.0,
      conditionText: currentCondition['text'] as String? ?? 'Clear',
      iconUrl: _normalizeIcon(currentCondition['icon'] as String?),
      humidity: (current['humidity'] as num?)?.toInt() ?? 0,
      windKph: (current['wind_kph'] as num?)?.toDouble() ?? 0.0,
      days: days,
      todayHours: todayHourList
          .map((e) => HourlyForecastModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class DailyForecastModel {
  final String? date;
  final double? maxTempC;
  final double? minTempC;
  final int? chanceOfRain;
  final String? conditionText;
  final String? iconUrl;

  const DailyForecastModel({
    required this.date,
    required this.maxTempC,
    required this.minTempC,
    required this.chanceOfRain,
    required this.conditionText,
    required this.iconUrl,
  });

  factory DailyForecastModel.fromJson(Map<String, dynamic> json) {
    final day = json['day'] as Map<String, dynamic>? ?? {};
    final condition = day['condition'] as Map<String, dynamic>? ?? {};

    return DailyForecastModel(
      date: json['date'] as String? ?? '',
      maxTempC: (day['maxtemp_c'] as num?)?.toDouble() ?? 0.0,
      minTempC: (day['mintemp_c'] as num?)?.toDouble() ?? 0.0,
      chanceOfRain: (day['daily_chance_of_rain'] as num?)?.toInt() ?? 0,
      conditionText: condition['text'] as String? ?? 'Clear',
      iconUrl: _normalizeIcon(condition['icon'] as String?),
    );
  }
}

class HourlyForecastModel {
  final String? time;
  final double? tempC;
  final int? chanceOfRain;
  final String? conditionText;
  final String? iconUrl;

  const HourlyForecastModel({
    required this.time,
    required this.tempC,
    required this.chanceOfRain,
    required this.conditionText,
    required this.iconUrl,
  });

  factory HourlyForecastModel.fromJson(Map<String, dynamic> json) {
    final condition = json['condition'] as Map<String, dynamic>? ?? {};

    return HourlyForecastModel(
      time: json['time'] as String? ?? '',
      tempC: (json['temp_c'] as num?)?.toDouble() ?? 0.0,
      chanceOfRain: (json['chance_of_rain'] as num?)?.toInt() ?? 0,
      conditionText: condition['text'] as String? ?? 'Clear',
      iconUrl: _normalizeIcon(condition['icon'] as String?),
    );
  }
}

String _normalizeIcon(String? rawIcon) {
  if (rawIcon == null || rawIcon.isEmpty) return '';
  return rawIcon.startsWith('//') ? 'https:$rawIcon' : rawIcon;
}
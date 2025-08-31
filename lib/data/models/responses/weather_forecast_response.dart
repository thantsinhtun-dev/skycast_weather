import 'package:skycast_weather/data/models/responses/base_response_model.dart';

import 'weather_response.dart';

class WeatherForecastResponse extends BaseResponseModel {
  String? cod;
  int? message;
  int? cnt;
  List<WeatherResponse>? list;

  WeatherForecastResponse({this.cod, this.message, this.cnt, this.list});

  @override
  Map<String, dynamic> toJson() => {
    "cod": cod,
    "message": message,
    "cnt": cnt,
    "list": list == null ? [] : List<dynamic>.from(list!.map((x) => x.toJson())),
  };

  @override
  WeatherForecastResponse fromJson(Map<String, dynamic> json) {
    return WeatherForecastResponse(
      cod: json["cod"],
      message: json["message"],
      cnt: json["cnt"],
      list: json["list"] == null
          ? []
          : List<WeatherResponse>.from(
              json["list"]!.map((x) => WeatherResponse().fromJson(x)),
            ),
    );
  }
}

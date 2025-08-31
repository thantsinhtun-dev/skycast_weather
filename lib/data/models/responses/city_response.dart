import 'package:skycast_weather/data/models/responses/base_response_model.dart';

class LocationResponse extends BaseResponseModel {
  List<CityResponse>? cityList;

  LocationResponse({this.cityList});

  @override
  Map<String, dynamic> toJson() => {
    "results": cityList == null
        ? []
        : List<dynamic>.from(cityList!.map((x) => x.toJson())),
  };

  @override
  LocationResponse fromJson(dynamic json) {
    return LocationResponse(
      cityList: List<CityResponse>.from(json.map((x) => CityResponse.fromJson(x))),
    );
  }
}

class CityResponse {
  String? name;
  LocalNames? localNames;
  double? lat;
  double? lon;
  String? country;
  String? state;

  CityResponse({
    this.name,
    this.localNames,
    this.lat,
    this.lon,
    this.country,
    this.state,
  });

  factory CityResponse.fromJson(Map<String, dynamic> json) => CityResponse(
    name: json["name"],
    localNames: json["local_names"] == null
        ? null
        : LocalNames.fromJson(json["local_names"]),
    lat: json["lat"]?.toDouble(),
    lon: json["lon"]?.toDouble(),
    country: json["country"],
    state: json["state"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "local_names": localNames?.toJson(),
    "lat": lat,
    "lon": lon,
    "country": country,
    "state": state,
  };
}

class LocalNames {
  String? sv;
  String? ru;
  String? en;

  LocalNames({this.sv, this.ru, this.en});

  factory LocalNames.fromJson(Map<String, dynamic> json) =>
      LocalNames(sv: json["sv"], ru: json["ru"], en: json["en"]);

  Map<String, dynamic> toJson() => {"sv": sv, "ru": ru, "en": en};
}

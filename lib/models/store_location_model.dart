// To parse this JSON data, do
//
//     final storeLocationModel = storeLocationModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

StoreLocationModel storeLocationModelFromJson(String str) => StoreLocationModel.fromJson(json.decode(str));

String storeLocationModelToJson(StoreLocationModel data) => json.encode(data.toJson());

class StoreLocationModel {
  final bool status;
  final List<CityDatum> cityData;

  StoreLocationModel({
    required this.status,
    required this.cityData,
  });

  StoreLocationModel copyWith({
    bool? status,
    List<CityDatum>? cityData,
  }) =>
      StoreLocationModel(
        status: status ?? this.status,
        cityData: cityData ?? this.cityData,
      );

  factory StoreLocationModel.fromJson(Map<String, dynamic> json) => StoreLocationModel(
    status: json["status"],
    cityData: List<CityDatum>.from(json["cityData"].map((x) => CityDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "cityData": List<dynamic>.from(cityData.map((x) => x.toJson())),
  };
}

class CityDatum {
  final String cityName;
  final String cityId;

  CityDatum({
    required this.cityName,
    required this.cityId,
  });

  CityDatum copyWith({
    String? cityName,
    String? cityId,
  }) =>
      CityDatum(
        cityName: cityName ?? this.cityName,
        cityId: cityId ?? this.cityId,
      );

  factory CityDatum.fromJson(Map<String, dynamic> json) => CityDatum(
    cityName: json["cityName"],
    cityId: json["cityId"],
  );

  Map<String, dynamic> toJson() => {
    "cityName": cityName,
    "cityId": cityId,
  };
}

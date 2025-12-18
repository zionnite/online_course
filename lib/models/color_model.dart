// To parse this JSON data, do
//
//     final productColorModel = productColorModelFromJson(jsonString);

import 'dart:convert';

ProductColorModel productColorModelFromJson(String str) => ProductColorModel.fromJson(json.decode(str));

String productColorModelToJson(ProductColorModel data) => json.encode(data.toJson());

class ProductColorModel {
  final bool status;
  final List<ColorDatum> colorData;

  ProductColorModel({
    required this.status,
    required this.colorData,
  });

  ProductColorModel copyWith({
    bool? status,
    List<ColorDatum>? colorData,
  }) =>
      ProductColorModel(
        status: status ?? this.status,
        colorData: colorData ?? this.colorData,
      );

  factory ProductColorModel.fromJson(Map<String, dynamic> json) => ProductColorModel(
        status: json["status"],
        colorData: List<ColorDatum>.from(json["colorData"].map((x) => ColorDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "colorData": List<dynamic>.from(colorData.map((x) => x.toJson())),
      };
}

class ColorDatum {
  final String colorCode;
  final String colorName;

  ColorDatum({
    required this.colorCode,
    required this.colorName,
  });

  ColorDatum copyWith({
    String? colorCode,
    String? colorName,
  }) =>
      ColorDatum(
        colorCode: colorCode ?? this.colorCode,
        colorName: colorName ?? this.colorName,
      );

  factory ColorDatum.fromJson(Map<String, dynamic> json) => ColorDatum(
        colorCode: json["colorCode"],
        colorName: json["colorName"],
      );

  Map<String, dynamic> toJson() => {
        "colorCode": colorCode,
        "colorName": colorName,
      };
}

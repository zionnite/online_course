// To parse this JSON data, do
//
//     final categoryModel = categoryModelFromJson(jsonString);

import 'dart:convert';

CategoryModel categoryModelFromJson(String str) => CategoryModel.fromJson(json.decode(str));

String categoryModelToJson(CategoryModel data) => json.encode(data.toJson());

class CategoryModel {
  final bool status;
  final List<CategoryDatum> categoryData;

  CategoryModel({
    required this.status,
    required this.categoryData,
  });

  CategoryModel copyWith({
    bool? status,
    List<CategoryDatum>? categoryData,
  }) =>
      CategoryModel(
        status: status ?? this.status,
        categoryData: categoryData ?? this.categoryData,
      );

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
        status: json["status"],
        categoryData: List<CategoryDatum>.from(json["categoryData"].map((x) => CategoryDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "categoryData": List<dynamic>.from(categoryData.map((x) => x.toJson())),
      };
}

class CategoryDatum {
  final dynamic catId;
  final String catName;
  final String catImg;
  final String catTitle;
  final String catSubTitle1;
  final String catSubTitle2;
  final String catDesc;

  CategoryDatum({
    required this.catId,
    required this.catName,
    required this.catImg,
    required this.catTitle,
    required this.catSubTitle1,
    required this.catSubTitle2,
    required this.catDesc,
  });

  CategoryDatum copyWith({
    dynamic catId,
    String? catName,
    String? catImg,
    String? catTitle,
    String? catSubTitle1,
    String? catSubTitle2,
    String? catDesc,
  }) =>
      CategoryDatum(
        catId: catId ?? this.catId,
        catName: catName ?? this.catName,
        catImg: catImg ?? this.catImg,
        catTitle: catTitle ?? this.catTitle,
        catSubTitle1: catSubTitle1 ?? this.catSubTitle1,
        catSubTitle2: catSubTitle2 ?? this.catSubTitle2,
        catDesc: catDesc ?? this.catDesc,
      );

  factory CategoryDatum.fromJson(Map<String, dynamic> json) => CategoryDatum(
        catId: json["catId"],
        catName: json["catName"],
        catImg: json["catImg"],
        catTitle: json["catTitle"],
        catSubTitle1: json["catSubTitle1"],
        catSubTitle2: json["catSubTitle2"],
        catDesc: json["catDesc"],
      );

  Map<String, dynamic> toJson() => {
        "catId": catId,
        "catName": catName,
        "catImg": catImg,
        "catTitle": catTitle,
        "catSubTitle1": catSubTitle1,
        "catSubTitle2": catSubTitle2,
        "catDesc": catDesc,
      };
}

// To parse this JSON data, do
//
//     final adSlideDataModel = adSlideDataModelFromJson(jsonString);

import 'dart:convert';

AdSlideDataModel adSlideDataModelFromJson(String str) => AdSlideDataModel.fromJson(json.decode(str));

String adSlideDataModelToJson(AdSlideDataModel data) => json.encode(data.toJson());

class AdSlideDataModel {
  final String status;
  final List<AdSlideDatum> adSlideData;

  AdSlideDataModel({
    required this.status,
    required this.adSlideData,
  });

  AdSlideDataModel copyWith({
    String? status,
    List<AdSlideDatum>? adSlideData,
  }) =>
      AdSlideDataModel(
        status: status ?? this.status,
        adSlideData: adSlideData ?? this.adSlideData,
      );

  factory AdSlideDataModel.fromJson(Map<String, dynamic> json) => AdSlideDataModel(
        status: json["status"],
        adSlideData: List<AdSlideDatum>.from(json["adSlideData"].map((x) => AdSlideDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "adSlideData": List<dynamic>.from(adSlideData.map((x) => x.toJson())),
      };
}

class AdSlideDatum {
  final String id;
  final String link;
  final String imgLink;
  final bool isNetworkImg;
  final String prodId;
  final bool isProductPromote;

  AdSlideDatum({
    required this.id,
    required this.link,
    required this.imgLink,
    required this.isNetworkImg,
    required this.prodId,
    required this.isProductPromote,
  });

  AdSlideDatum copyWith({
    String? id,
    String? link,
    String? imgLink,
    bool? isNetworkImg,
    String? prodId,
    bool? isProductPromote,
  }) =>
      AdSlideDatum(
        id: id ?? this.id,
        link: link ?? this.link,
        imgLink: imgLink ?? this.imgLink,
        isNetworkImg: isNetworkImg ?? this.isNetworkImg,
        prodId: prodId ?? this.prodId,
        isProductPromote: isProductPromote ?? this.isProductPromote,
      );

  factory AdSlideDatum.fromJson(Map<String, dynamic> json) => AdSlideDatum(
        id: json["id"],
        link: json["link"],
        imgLink: json["imgLink"],
        isNetworkImg: json["isNetworkImg"],
        prodId: json["prodId"],
        isProductPromote: json["isProductPromote"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "link": link,
        "imgLink": imgLink,
        "isNetworkImg": isNetworkImg,
        "prodId": prodId,
        "isProductPromote": isProductPromote,
      };
}

// To parse this JSON data, do
//
//     final slidingOffersModel = slidingOffersModelFromJson(jsonString);

import 'dart:convert';

SlidingOffersModel slidingOffersModelFromJson(String str) => SlidingOffersModel.fromJson(json.decode(str));

String slidingOffersModelToJson(SlidingOffersModel data) => json.encode(data.toJson());

class SlidingOffersModel {
  final bool status;
  final List<SlideDatum> slideData;

  SlidingOffersModel({
    required this.status,
    required this.slideData,
  });

  SlidingOffersModel copyWith({
    bool? status,
    List<SlideDatum>? slideData,
  }) =>
      SlidingOffersModel(
        status: status ?? this.status,
        slideData: slideData ?? this.slideData,
      );

  factory SlidingOffersModel.fromJson(Map<String, dynamic> json) => SlidingOffersModel(
        status: json["status"],
        slideData: List<SlideDatum>.from(json["slideData"].map((x) => SlideDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "slideData": List<dynamic>.from(slideData.map((x) => x.toJson())),
      };
}

class SlideDatum {
  final dynamic id;
  final dynamic prodId;
  final String title;
  final String subTitle;
  final String desc;
  final String link;
  final String imgLink;
  final bool isNetworkImg;
  final bool isImageOnly;

  SlideDatum({
    required this.id,
    required this.prodId,
    required this.title,
    required this.subTitle,
    required this.desc,
    required this.link,
    required this.imgLink,
    required this.isNetworkImg,
    required this.isImageOnly,
  });

  SlideDatum copyWith({
    dynamic id,
    dynamic prodId,
    String? title,
    String? subTitle,
    String? desc,
    String? link,
    String? imgLink,
    bool? isNetworkImg,
    bool? isImageOnly,
  }) =>
      SlideDatum(
        id: id ?? this.id,
        prodId: prodId ?? this.prodId,
        title: title ?? this.title,
        subTitle: subTitle ?? this.subTitle,
        desc: desc ?? this.desc,
        link: link ?? this.link,
        imgLink: imgLink ?? this.imgLink,
        isNetworkImg: isNetworkImg ?? this.isNetworkImg,
        isImageOnly: isImageOnly ?? this.isImageOnly,
      );

  factory SlideDatum.fromJson(Map<String, dynamic> json) => SlideDatum(
        id: json["id"],
        prodId: json["prodId"],
        title: json["title"],
        subTitle: json["subTitle"],
        desc: json["desc"],
        link: json["link"],
        imgLink: json["imgLink"],
        isNetworkImg: json["isNetworkImg"],
        isImageOnly: json["isImageOnly"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "prodId": prodId,
        "title": title,
        "subTitle": subTitle,
        "desc": desc,
        "link": link,
        "imgLink": imgLink,
        "isNetworkImg": isNetworkImg,
        "isImageOnly": isImageOnly,
      };
}

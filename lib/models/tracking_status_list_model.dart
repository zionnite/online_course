// To parse this JSON data, do
//
//     final trackingStatusListModel = trackingStatusListModelFromJson(jsonString);

import 'dart:convert';

TrackingStatusListModel trackingStatusListModelFromJson(String str) => TrackingStatusListModel.fromJson(json.decode(str));

String trackingStatusListModelToJson(TrackingStatusListModel data) => json.encode(data.toJson());

class TrackingStatusListModel {
  final bool status;
  final List<TrackingListDatum> trackingListData;

  TrackingStatusListModel({
    required this.status,
    required this.trackingListData,
  });

  TrackingStatusListModel copyWith({
    bool? status,
    List<TrackingListDatum>? trackingListData,
  }) =>
      TrackingStatusListModel(
        status: status ?? this.status,
        trackingListData: trackingListData ?? this.trackingListData,
      );

  factory TrackingStatusListModel.fromJson(Map<String, dynamic> json) => TrackingStatusListModel(
        status: json["status"],
        trackingListData: List<TrackingListDatum>.from(json["trackingListData"].map((x) => TrackingListDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "trackingListData": List<dynamic>.from(trackingListData.map((x) => x.toJson())),
      };
}

class TrackingListDatum {
  final String statusName;
  final String statusValue;

  TrackingListDatum({
    required this.statusName,
    required this.statusValue,
  });

  TrackingListDatum copyWith({
    String? statusName,
    String? statusValue,
  }) =>
      TrackingListDatum(
        statusName: statusName ?? this.statusName,
        statusValue: statusValue ?? this.statusValue,
      );

  factory TrackingListDatum.fromJson(Map<String, dynamic> json) => TrackingListDatum(
        statusName: json["statusName"],
        statusValue: json["statusValue"],
      );

  Map<String, dynamic> toJson() => {
        "statusName": statusName,
        "statusValue": statusValue,
      };
}

// To parse this JSON data, do
//
//     final walletModel = walletModelFromJson(jsonString);

import 'dart:convert';

WalletModel walletModelFromJson(String str) => WalletModel.fromJson(json.decode(str));

String walletModelToJson(WalletModel data) => json.encode(data.toJson());

class WalletModel {
  final String status;
  final List<WalletDatum> walletData;

  WalletModel({
    required this.status,
    required this.walletData,
  });

  WalletModel copyWith({
    String? status,
    List<WalletDatum>? walletData,
  }) =>
      WalletModel(
        status: status ?? this.status,
        walletData: walletData ?? this.walletData,
      );

  factory WalletModel.fromJson(Map<String, dynamic> json) => WalletModel(
        status: json["status"],
        walletData: List<WalletDatum>.from(json["walletData"].map((x) => WalletDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "walletData": List<dynamic>.from(walletData.map((x) => x.toJson())),
      };
}

class WalletDatum {
  final dynamic id;
  final String amount;
  final String date;
  final String sender;
  final String type;
  final String transDesc;
  final String time;
  final String status;
  final dynamic userId;
  final dynamic day;
  final String month;
  final dynamic year;
  final String ref;

  WalletDatum({
    required this.id,
    required this.amount,
    required this.date,
    required this.sender,
    required this.type,
    required this.transDesc,
    required this.time,
    required this.status,
    required this.userId,
    required this.day,
    required this.month,
    required this.year,
    required this.ref,
  });

  WalletDatum copyWith({
    dynamic id,
    String? amount,
    String? date,
    String? sender,
    String? type,
    String? transDesc,
    String? time,
    String? status,
    dynamic userId,
    dynamic day,
    String? month,
    dynamic year,
    String? ref,
  }) =>
      WalletDatum(
        id: id ?? this.id,
        amount: amount ?? this.amount,
        date: date ?? this.date,
        sender: sender ?? this.sender,
        type: type ?? this.type,
        transDesc: transDesc ?? this.transDesc,
        time: time ?? this.time,
        status: status ?? this.status,
        userId: userId ?? this.userId,
        day: day ?? this.day,
        month: month ?? this.month,
        year: year ?? this.year,
        ref: ref ?? this.ref,
      );

  factory WalletDatum.fromJson(Map<String, dynamic> json) => WalletDatum(
        id: json["id"],
        amount: json["amount"],
        date: json["date"],
        sender: json["sender"],
        type: json["type"],
        transDesc: json["transDesc"],
        time: json["time"],
        status: json["status"],
        userId: json["user_id"],
        day: json["day"],
        month: json["month"],
        year: json["year"],
        ref: json["ref"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "amount": amount,
        "date": date,
        "sender": sender,
        "type": type,
        "transDesc": transDesc,
        "time": time,
        "status": status,
        "user_id": userId,
        "day": day,
        "month": month,
        "year": year,
        "ref": ref,
      };
}

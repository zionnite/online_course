// To parse this JSON data, do
//
//     final payStackBankListModel = payStackBankListModelFromJson(jsonString);

import 'dart:convert';

PayStackBankListModel payStackBankListModelFromJson(String str) => PayStackBankListModel.fromJson(json.decode(str));

String payStackBankListModelToJson(PayStackBankListModel data) => json.encode(data.toJson());

class PayStackBankListModel {
  final bool status;
  final String message;
  final List<Datum> data;

  PayStackBankListModel({
    required this.status,
    required this.message,
    required this.data,
  });

  PayStackBankListModel copyWith({
    bool? status,
    String? message,
    List<Datum>? data,
  }) =>
      PayStackBankListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory PayStackBankListModel.fromJson(Map<String, dynamic> json) => PayStackBankListModel(
        status: json["status"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  final int id;
  final String name;
  final String slug;
  final String code;
  final String longcode;
  final Gateway gateway;
  final bool payWithBank;
  final bool supportsTransfer;
  final bool active;
  final Country country;
  final Currency currency;
  final Type type;
  final bool isDeleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  Datum({
    required this.id,
    required this.name,
    required this.slug,
    required this.code,
    required this.longcode,
    required this.gateway,
    required this.payWithBank,
    required this.supportsTransfer,
    required this.active,
    required this.country,
    required this.currency,
    required this.type,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });

  Datum copyWith({
    int? id,
    String? name,
    String? slug,
    String? code,
    String? longcode,
    Gateway? gateway,
    bool? payWithBank,
    bool? supportsTransfer,
    bool? active,
    Country? country,
    Currency? currency,
    Type? type,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        code: code ?? this.code,
        longcode: longcode ?? this.longcode,
        gateway: gateway ?? this.gateway,
        payWithBank: payWithBank ?? this.payWithBank,
        supportsTransfer: supportsTransfer ?? this.supportsTransfer,
        active: active ?? this.active,
        country: country ?? this.country,
        currency: currency ?? this.currency,
        type: type ?? this.type,
        isDeleted: isDeleted ?? this.isDeleted,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        slug: json["slug"],
        code: json["code"],
        longcode: json["longcode"],
        gateway: gatewayValues.map[json["gateway"]] ?? Gateway.EMPTY,
        payWithBank: json["pay_with_bank"],
        supportsTransfer: json["supports_transfer"],
        active: json["active"],
        country: countryValues.map[json["country"]]!,
        currency: currencyValues.map[json["currency"]]!,
        type: typeValues.map[json["type"]]!,
        isDeleted: json["is_deleted"],
        createdAt: DateTime.tryParse(json["createdAt"]) ?? DateTime.now(),
        updatedAt: DateTime.tryParse(json["updatedAt"]) ?? DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slug": slug,
        "code": code,
        "longcode": longcode,
        "gateway": gatewayValues.reverse[gateway],
        "pay_with_bank": payWithBank,
        "supports_transfer": supportsTransfer,
        "active": active,
        "country": countryValues.reverse[country],
        "currency": currencyValues.reverse[currency],
        "type": typeValues.reverse[type],
        "is_deleted": isDeleted,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
      };
}

enum Country { NIGERIA }

final countryValues = EnumValues({"Nigeria": Country.NIGERIA});

enum Currency { NGN }

final currencyValues = EnumValues({"NGN": Currency.NGN});

enum Gateway { DIGITALBANKMANDATE, EMANDATE, EMPTY, IBANK, NULL }

final gatewayValues = EnumValues({"digitalbankmandate": Gateway.DIGITALBANKMANDATE, "emandate": Gateway.EMANDATE, "": Gateway.EMPTY, "ibank": Gateway.IBANK, "null": Gateway.NULL});

enum Type { NUBAN }

final typeValues = EnumValues({"nuban": Type.NUBAN});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

// To parse this JSON data, do
//
//     final addressModel = addressModelFromJson(jsonString);

import 'dart:convert';

AddressModel addressModelFromJson(String str) => AddressModel.fromJson(json.decode(str));

String addressModelToJson(AddressModel data) => json.encode(data.toJson());

class AddressModel {
  final bool status;
  final List<AddressDatum> addressData;

  AddressModel({
    required this.status,
    required this.addressData,
  });

  AddressModel copyWith({
    bool? status,
    List<AddressDatum>? addressData,
  }) =>
      AddressModel(
        status: status ?? this.status,
        addressData: addressData ?? this.addressData,
      );

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        status: json["status"],
        addressData: List<AddressDatum>.from(json["addressData"].map((x) => AddressDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "addressData": List<dynamic>.from(addressData.map((x) => x.toJson())),
      };
}

class AddressDatum {
  final String id;
  final String address;
  final String addressStatus;

  AddressDatum({
    required this.id,
    required this.address,
    required this.addressStatus,
  });

  AddressDatum copyWith({
    String? id,
    String? address,
    String? addressStatus,
  }) =>
      AddressDatum(
        id: id ?? this.id,
        address: address ?? this.address,
        addressStatus: addressStatus ?? this.addressStatus,
      );

  factory AddressDatum.fromJson(Map<String, dynamic> json) => AddressDatum(
        id: json["id"],
        address: json["address"],
        addressStatus: json["addressStatus"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "address": address,
        "addressStatus": addressStatus,
      };
}

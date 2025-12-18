// To parse this JSON data, do
//
//     final orderModel = orderModelFromJson(jsonString);

import 'dart:convert';

OrderModel orderModelFromJson(String str) => OrderModel.fromJson(json.decode(str));

String orderModelToJson(OrderModel data) => json.encode(data.toJson());

class OrderModel {
  final bool status;
  final List<ProductDatum> productData;

  OrderModel({
    required this.status,
    required this.productData,
  });

  OrderModel copyWith({
    bool? status,
    List<ProductDatum>? productData,
  }) =>
      OrderModel(
        status: status ?? this.status,
        productData: productData ?? this.productData,
      );

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
        status: json["status"],
        productData: List<ProductDatum>.from(json["productData"].map((x) => ProductDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "productData": List<dynamic>.from(productData.map((x) => x.toJson())),
      };
}

class ProductDatum {
  late dynamic orderId;
  late dynamic prodId;
  late dynamic prodName;
  late dynamic prodImg;
  late dynamic prodColor;
  late dynamic prodSize;
  late dynamic prodQty;
  late dynamic prodPrice;
  late dynamic prodSubTotal;
  late dynamic catId;
  late dynamic catName;
  late dynamic subCatId;
  late dynamic subCatName;
  late dynamic orderAddress;
  late dynamic trackingId;
  late dynamic customerName;
  late dynamic customerEmail;
  late dynamic customerPhone;
  late dynamic customerAddress;
  late dynamic customerImg;
  late dynamic paymentStatus;
  late dynamic requestStatus;
  late dynamic deliveryStatus;
  late List<TrackingOrder> trackingOrder;
  late dynamic discount;

  ProductDatum({
    required this.orderId,
    required this.prodId,
    required this.prodName,
    required this.prodImg,
    required this.prodColor,
    required this.prodSize,
    required this.prodQty,
    required this.prodPrice,
    required this.prodSubTotal,
    required this.catId,
    required this.catName,
    required this.subCatId,
    required this.subCatName,
    required this.orderAddress,
    required this.trackingId,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.customerAddress,
    required this.customerImg,
    required this.paymentStatus,
    required this.requestStatus,
    required this.deliveryStatus,
    required this.trackingOrder,
    required this.discount,
  });

  ProductDatum copyWith({
    dynamic? orderId,
    dynamic? prodId,
    dynamic? prodName,
    dynamic? prodImg,
    dynamic? prodColor,
    dynamic? prodSize,
    dynamic? prodQty,
    dynamic? prodPrice,
    dynamic? prodSubTotal,
    dynamic? catId,
    dynamic? catName,
    dynamic? subCatId,
    dynamic subCatName,
    dynamic? orderAddress,
    dynamic? trackingId,
    dynamic? customerName,
    dynamic? customerEmail,
    dynamic? customerPhone,
    dynamic? customerAddress,
    dynamic? customerImg,
    dynamic? paymentStatus,
    dynamic? requestStatus,
    dynamic? deliveryStatus,
    List<TrackingOrder>? trackingOrder,
    dynamic? discount,
  }) =>
      ProductDatum(
        orderId: orderId ?? this.orderId,
        prodId: prodId ?? this.prodId,
        prodName: prodName ?? this.prodName,
        prodImg: prodImg ?? this.prodImg,
        prodColor: prodColor ?? this.prodColor,
        prodSize: prodSize ?? this.prodSize,
        prodQty: prodQty ?? this.prodQty,
        prodPrice: prodPrice ?? this.prodPrice,
        prodSubTotal: prodSubTotal ?? this.prodSubTotal,
        catId: catId ?? this.catId,
        catName: catName ?? this.catName,
        subCatId: subCatId ?? this.subCatId,
        subCatName: subCatName ?? this.subCatName,
        orderAddress: orderAddress ?? this.orderAddress,
        trackingId: orderAddress ?? this.trackingId,
        customerName: customerName ?? this.customerName,
        customerEmail: customerEmail ?? this.customerEmail,
        customerPhone: customerPhone ?? this.customerPhone,
        customerImg: customerImg ?? this.customerImg,
        customerAddress: customerAddress ?? this.customerAddress,
        paymentStatus: requestStatus ?? this.paymentStatus,
        requestStatus: requestStatus ?? this.requestStatus,
        deliveryStatus: deliveryStatus ?? this.deliveryStatus,
        trackingOrder: trackingOrder ?? this.trackingOrder,
        discount: discount ?? this.discount,
      );

  factory ProductDatum.fromJson(Map<String, dynamic> json) => ProductDatum(
        orderId: json["order_id"],
        prodId: json["prodId"],
        prodName: json["prodName"],
        prodImg: json["prodImg"],
        prodColor: json["prodColor"],
        prodSize: json["prodSize"],
        prodQty: json["prodQty"],
        prodPrice: json["prodPrice"],
        prodSubTotal: json["prodSubTotal"],
        catId: json["catId"],
        catName: json["catName"],
        subCatId: json["subCatId"],
        subCatName: json["subCatName"],
        orderAddress: json["orderAddress"],
        trackingId: json["trackingId"],
        trackingOrder: List<TrackingOrder>.from(json["trackingOrder"].map((x) => TrackingOrder.fromJson(x))),
        customerName: json["customerName"],
        customerEmail: json["customerEmail"],
        customerPhone: json["customerPhone"],
        customerAddress: json["customerAddress"],
        customerImg: json["customerImg"],
        paymentStatus: json["paymentStatus"],
        requestStatus: json["requestStatus"],
        deliveryStatus: json["deliveryStatus"],
        discount: json["discount"],
      );

  Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "prodId": prodId,
        "prodName": prodName,
        "prodImg": prodImg,
        "prodColor": prodColor,
        "prodSize": prodSize,
        "prodQty": prodQty,
        "prodPrice": prodPrice,
        "prodSubTotal": prodSubTotal,
        "catId": catId,
        "catName": catName,
        "subCatId": subCatId,
        "subCatName": subCatName,
        "orderAddress": orderAddress,
        "trackingId": trackingId,
        "customerName": customerName,
        "customerEmail": customerEmail,
        "customerPhone": customerPhone,
        "customerAddress": customerAddress,
        "customerImg": customerImg,
        "paymentStatus": paymentStatus,
        "requestStatus": requestStatus,
        "deliveryStatus": deliveryStatus,
        "trackingOrder": List<dynamic>.from(trackingOrder.map((x) => x.toJson())),
        "discount": discount,
      };
}

class TrackingOrder {
  final String trackingId;
  final String trackingStatus;
  final List<dynamic> orderList;
  final List<dynamic> shippedList;
  final List<dynamic> outOfDeliveryList;
  final List<dynamic> deliveredList;

  TrackingOrder({
    required this.trackingId,
    required this.trackingStatus,
    required this.orderList,
    required this.shippedList,
    required this.outOfDeliveryList,
    required this.deliveredList,
  });

  TrackingOrder copyWith({
    String? trackingId,
    String? trackingStatus,
    List<dynamic>? orderList,
    List<dynamic>? shippedList,
    List<dynamic>? outOfDeliveryList,
    List<dynamic>? deliveredList,
  }) =>
      TrackingOrder(
        trackingId: trackingId ?? this.trackingId,
        trackingStatus: trackingStatus ?? this.trackingStatus,
        orderList: orderList ?? this.orderList,
        shippedList: shippedList ?? this.shippedList,
        outOfDeliveryList: outOfDeliveryList ?? this.outOfDeliveryList,
        deliveredList: deliveredList ?? this.deliveredList,
      );

  factory TrackingOrder.fromJson(Map<String, dynamic> json) => TrackingOrder(
        trackingId: json["trackingId"],
        trackingStatus: json["trackingStatus"],
        orderList: List<dynamic>.from(json["orderList"].map((x) => x)),
        shippedList: List<dynamic>.from(json["shippedList"].map((x) => x)),
        outOfDeliveryList: List<dynamic>.from(json["outOfDeliveryList"].map((x) => x)),
        deliveredList: List<dynamic>.from(json["deliveredList"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "trackingId": trackingId,
        "trackingStatus": trackingStatus,
        "orderList": List<dynamic>.from(orderList.map((x) => x.toJson())),
        "shippedList": List<dynamic>.from(shippedList.map((x) => x.toJson())),
        "outOfDeliveryList": List<dynamic>.from(outOfDeliveryList.map((x) => x)),
        "deliveredList": List<dynamic>.from(deliveredList.map((x) => x)),
      };
}

class OrderListElement {
  final String itemDesc;
  final String date;

  OrderListElement({
    required this.itemDesc,
    required this.date,
  });

  OrderListElement copyWith({
    String? itemDesc,
    String? date,
  }) =>
      OrderListElement(
        itemDesc: itemDesc ?? this.itemDesc,
        date: date ?? this.date,
      );

  factory OrderListElement.fromJson(Map<String, dynamic> json) => OrderListElement(
        itemDesc: json["itemDesc"],
        date: json["date"],
      );

  Map<String, dynamic> toJson() => {
        "itemDesc": itemDesc,
        "date": date,
      };
}

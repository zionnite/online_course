// To parse this JSON data, do
//
//      productModel = productModelFromJson(jsonString);

import 'dart:convert';

ProductModel productModelFromJson(String str) => ProductModel.fromJson(json.decode(str));

String productModelToJson(ProductModel data) => json.encode(data.toJson());

class ProductModel {
  bool status;
  List<ProductDatum> productData;

  ProductModel({
    required this.status,
    required this.productData,
  });

  ProductModel copyWith({
    bool? status,
    List<ProductDatum>? productData,
  }) =>
      ProductModel(
        status: status ?? this.status,
        productData: productData ?? this.productData,
      );

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        status: json["status"],
        productData: List<ProductDatum>.from(json["productData"].map((x) => ProductDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "productData": List<dynamic>.from(productData.map((x) => x.toJson())),
      };
}

class ProductDatum {
  String prodId;
  String prodImg;
  int prodRating;
  int prodRatingCounter;
  String prodPrice;
  String prodName;
  String prodDesc;
  String prodStatus;
  String prodBunk;
  String catId;
  String subCatId;
  String catName;
  String prodSizes;
  String prodColors;
  double prodDiscount;
  bool isWish;
  bool isNetworkImg;
  String brandName;
  String itemSold;
  List<ImagesList> imagesList;
  String cityName;
  String expectedNumOfDays;

  ProductDatum({
    required this.prodId,
    required this.prodImg,
    required this.prodRating,
    required this.prodRatingCounter,
    required this.prodPrice,
    required this.prodName,
    required this.prodDesc,
    required this.prodStatus,
    required this.prodBunk,
    required this.catId,
    required this.subCatId,
    required this.catName,
    required this.prodSizes,
    required this.prodColors,
    required this.prodDiscount,
    required this.isWish,
    required this.isNetworkImg,
    required this.brandName,
    required this.itemSold,
    required this.imagesList,
    required this.cityName,
    required this.expectedNumOfDays,
  });

  ProductDatum copyWith({
    String? prodId,
    String? prodImg,
    int? prodRating,
    int? prodRatingCounter,
    String? prodPrice,
    String? prodName,
    String? prodDesc,
    String? prodStatus,
    String? prodBunk,
    String? catId,
    String? subCatId,
    String? catName,
    String? prodSizes,
    String? prodColors,
    double? prodDiscount,
    bool? isWish,
    bool? isNetworkImg,
    String? brandName,
    String? itemSold,
    List<ImagesList>? imagesList,
    String? cityName,
    String? expectedNumOfDays,
  }) =>
      ProductDatum(
        prodId: prodId ?? this.prodId,
        prodImg: prodImg ?? this.prodImg,
        prodRating: prodRating ?? this.prodRating,
        prodRatingCounter: prodRatingCounter ?? this.prodRatingCounter,
        prodPrice: prodPrice ?? this.prodPrice,
        prodName: prodName ?? this.prodName,
        prodDesc: prodDesc ?? this.prodDesc,
        prodStatus: prodStatus ?? this.prodStatus,
        prodBunk: prodBunk ?? this.prodBunk,
        catId: catId ?? this.catId,
        subCatId: subCatId ?? this.subCatId,
        catName: catName ?? this.catName,
        prodSizes: prodSizes ?? this.prodSizes,
        prodColors: prodColors ?? this.prodColors,
        prodDiscount: prodDiscount ?? this.prodDiscount,
        isWish: isWish ?? this.isWish,
        isNetworkImg: isNetworkImg ?? this.isNetworkImg,
        brandName: brandName ?? this.brandName,
        itemSold: itemSold ?? this.itemSold,
        imagesList: imagesList ?? this.imagesList,
        cityName: cityName ?? this.cityName,
        expectedNumOfDays: expectedNumOfDays ?? this.expectedNumOfDays,
      );

  factory ProductDatum.fromJson(Map<String, dynamic> json) => ProductDatum(
        prodId: json["prodId"],
        prodImg: json["prodImg"],
        prodRating: json["prodRating"],
        prodRatingCounter: json["prodRatingCounter"],
        prodPrice: json["prodPrice"],
        prodName: json["prodName"],
        prodDesc: json["prodDesc"],
        prodStatus: json["prodStatus"],
        prodBunk: json["prodBunk"],
        catId: json["catId"],
        subCatId: json["subCatId"],
        catName: json["catName"],
        prodSizes: json["prodSizes"],
        prodColors: json["prodColors"],
        prodDiscount: json["prodDiscount"]?.toDouble(),
        isWish: json["isWish"],
        isNetworkImg: json["isNetworkImg"],
        brandName: json["brandName"],
        itemSold: json["itemSold"],
        imagesList: List<ImagesList>.from(json["imagesList"].map((x) => ImagesList.fromJson(x))),
        cityName: json["cityName"],
        expectedNumOfDays: json["expectedNumOfDays"],
      );

  Map<String, dynamic> toJson() => {
        "prodId": prodId,
        "prodImg": prodImg,
        "prodRating": prodRating,
        "prodRatingCounter": prodRatingCounter,
        "prodPrice": prodPrice,
        "prodName": prodName,
        "prodDesc": prodDesc,
        "prodStatus": prodStatus,
        "prodBunk": prodBunk,
        "catId": catId,
        "subCatId": subCatId,
        "catName": catName,
        "prodSizes": prodSizes,
        "prodColors": prodColors,
        "prodDiscount": prodDiscount,
        "isWish": isWish,
        "isNetworkImg": isNetworkImg,
        "brandName": brandName,
        "itemSold": itemSold,
        "imagesList": List<dynamic>.from(imagesList.map((x) => x.toJson())),
        "cityName": cityName,
        "expectedNumOfDays": expectedNumOfDays,
      };
}

class ImagesList {
  String imgId;
  String prodId;
  String imageLink;
  bool isNetworkImg;

  ImagesList({
    required this.imgId,
    required this.prodId,
    required this.imageLink,
    required this.isNetworkImg,
  });

  ImagesList copyWith({
    String? imgId,
    String? prodId,
    String? imageLink,
    bool? isNetworkImg,
  }) =>
      ImagesList(
        imgId: imgId ?? this.imgId,
        prodId: prodId ?? this.prodId,
        imageLink: imageLink ?? this.imageLink,
        isNetworkImg: isNetworkImg ?? this.isNetworkImg,
      );

  factory ImagesList.fromJson(Map<String, dynamic> json) => ImagesList(
        imgId: json["imgId"],
        prodId: json["prodId"],
        imageLink: json["imageLink"],
        isNetworkImg: json["isNetworkImg"],
      );

  Map<String, dynamic> toJson() => {
        "imgId": imgId,
        "prodId": prodId,
        "imageLink": imageLink,
        "isNetworkImg": isNetworkImg,
      };
}

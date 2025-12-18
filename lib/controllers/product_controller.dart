import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_course/models/color_model.dart';
import 'package:online_course/models/paystack_bank_list_model.dart';
import 'package:online_course/models/product_model.dart' as prod;
import 'package:online_course/models/review_rating_model.dart';
import 'package:online_course/models/store_location_model.dart';
import 'package:online_course/services/api_service.dart';
import 'package:online_course/utils/custom_colors.dart';
import 'package:online_course/utils/general_util.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductController extends GetxController {
  ProductController get getXID => Get.find<ProductController>();
  //

  var isProductProcessing = 'null'.obs;
  var isBestSellingProductProcessing = 'null'.obs;
  var isFeatureProductProcessing = 'null'.obs;
  var isSecProcessing = 'null'.obs;
  var isProductHighlightProcessing = 'null'.obs;
  var isCatProcessing = 'null'.obs;
  var isWishProductProcessing = 'null'.obs;
  var isSearchProductProcessing = 'null'.obs;
  var isReviewRatingProcessing = 'null'.obs;
  var isColorProcessing = 'null'.obs;
  var isCityProcessing = 'null'.obs;
  var searchKeyWord = ''.obs;
  var secKey = ''.obs;

  var allList = <prod.ProductDatum>[].obs;
  var productList = <prod.ProductDatum>[].obs;
  var productCatList = <prod.ProductDatum>[].obs;
  var productWishList = <prod.ProductDatum>[].obs;
  var productSearchList = <prod.ProductDatum>[].obs;
  var singleProdList = <prod.ProductDatum>[].obs;
  var productHighlightedList = <prod.ProductDatum>[].obs;
  var reviewRatingList = <ReviewDatum>[].obs;
  var reviewStoreRatingList = <ReviewDatum>[].obs;
  var updateRatingList = <ReviewDatum>[].obs;
  var colorList = <ColorDatum>[].obs;
  var bestSellingProductList = <prod.ProductDatum>[].obs;
  var featureProductList = <prod.ProductDatum>[].obs;

  //storeOwner
  var isStoreProductProcessing = 'null'.obs;
  var isStoreReviewRatingProcessing = 'null'.obs;
  var storeProductList = <prod.ProductDatum>[].obs;
  var insertProductList = <prod.ProductDatum>[].obs;

  var isPayStackBankListProcessing = 'null'.obs;
  var payStackBankList = <Datum>[].obs;
  var cityList = <CityDatum>[].obs;

  String? userId;
  bool? adminStatus;

  bool isUserLogin = false;

  initStateData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var isUserLogin1 = prefs.getBool('isUserLogin') ?? false;

    isUserLogin = isUserLogin1;
  }

  @override
  void onInit() async {
    super.onInit();
    initStateData();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('user_id');
    adminStatus = prefs.getBool('admin_status');
    await fetchBestSellingProduct(
      pageNum: 1,
      userId: userId.toString(),
      adminStatus: adminStatus.toString(),
      cityName: 'all_city',
    );
    await fetchFeatureProduct(pageNum: 1, userId: userId.toString());
    await fetchProduct(
      pageNum: 1,
      userId: userId.toString(),
      adminStatus: adminStatus.toString(),
      cityName: 'all_city',
    );
    await fetchWishProduct(1, userId.toString(), adminStatus.toString());
    await fetchPayStackKey();
    await fetchRaveApiKey();
    await fetchColor();
  }

  fetchPayStackKey() async {
    var seeker = await ApiServices.getPayStackKey();
    if (seeker != 'false') {
      isSecProcessing.value = 'yes';
      return seeker;
    } else {
      isSecProcessing.value = 'no';
    }
  }

  fetchRaveApiKey() async {
    var seeker = await ApiServices.fetchRaveApiKey();
    if (seeker != 'false') {
      isSecProcessing.value = 'yes';
      return seeker;
    } else {
      isSecProcessing.value = 'no';
    }
  }

  fetchProduct({
    required int pageNum,
    required String userId,
    required String adminStatus,
    required String cityName,
  }) async {
    productList.clear();
    isProductProcessing.value = 'null';
    var seeker = await ApiServices.getAllProduct(
      pageNum: pageNum,
      userId: userId,
      adminStatus: adminStatus,
      cityName: cityName,
    );

    if (seeker != null) {
      isProductProcessing.value = 'yes';
      productList.value = seeker.cast<prod.ProductDatum>();
      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {
      isProductProcessing.value = 'no';
    }
  }

  fetchProductMore({
    required int pageNum,
    required String userId,
    required String adminStatus,
    required String cityName,
  }) async {
    var seeker = await ApiServices.getAllProduct(
      pageNum: pageNum,
      userId: userId,
      adminStatus: adminStatus,
      cityName: cityName,
    );
    if (seeker != null) {
      productList.addAll(seeker.cast<prod.ProductDatum>());
      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {}
  }

  toggleFav({required String userId, required String prodId}) async {
    await initStateData();
    if (!isUserLogin) {
      showSnackBar(
        title: 'Oops!',
        msg: 'You need to Login before you can perform this action',
        backgroundColor: colorBlack,
      );
      return false;
    }
    String status = await ApiServices.toggleLike(userId, prodId);
    return status;
  }

  fetchDisProduct(prodId, userId, adminStatus) async {
    singleProdList.clear();
    isProductProcessing.value = 'null';
    var seeker = await ApiServices.getProduct(prodId, userId, adminStatus);

    if (seeker != null) {
      isProductProcessing.value = 'yes';

      singleProdList.value = seeker.cast<prod.ProductDatum>();
      singleProdList.refresh();

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {
      isProductProcessing.value = 'no';
    }
  }

  fetchCatProduct(pageNum, user_id, admin_status, cat_id) async {
    isCatProcessing.value = 'null';
    productCatList.clear();
    var seeker = await ApiServices.getCatProduct(
      pageNum,
      user_id,
      admin_status,
      cat_id,
    );

    if (seeker != null) {
      isCatProcessing.value = 'yes';
      productCatList.value = seeker.cast<prod.ProductDatum>();

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {
      isCatProcessing.value = 'no';
    }
  }

  fetchCatProductMore(pageNum, user_id, admin_status, cat_id) async {
    var seeker = await ApiServices.getCatProduct(
      pageNum,
      user_id,
      admin_status,
      cat_id,
    );
    if (seeker != null) {
      productCatList.addAll(seeker.cast<prod.ProductDatum>());

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {}
  }

  fetchWishProduct(pageNum, user_id, admin_status) async {
    isWishProductProcessing.value = 'null';
    var seeker = await ApiServices.getWishProduct(
      pageNum,
      user_id,
      admin_status,
    );

    if (seeker != null) {
      isWishProductProcessing.value = 'yes';
      productWishList.value = seeker.cast<prod.ProductDatum>();

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {
      isWishProductProcessing.value = 'no';
    }
  }

  fetchWishProductMore(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getWishProduct(
      pageNum,
      user_id,
      admin_status,
    );
    if (seeker != null) {
      productWishList.addAll(seeker.cast<prod.ProductDatum>());

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {}
  }

  fetchProductByCatName(pageNum, user_id, admin_status, catName) async {
    productHighlightedList.clear();
    isProductHighlightProcessing.value = 'null';
    var seeker = await ApiServices.getCatNameProduct(
      pageNum,
      user_id,
      admin_status,
      catName,
    );

    if (seeker != null) {
      isProductHighlightProcessing.value = 'yes';
      productHighlightedList.value = seeker.cast<prod.ProductDatum>();

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {
      isProductHighlightProcessing.value = 'no';
    }
  }

  fetchProductByCatNameMore(pageNum, user_id, admin_status, catName) async {
    var seeker = await ApiServices.getCatNameProduct(
      pageNum,
      user_id,
      admin_status,
      catName,
    );
    if (seeker != null) {
      productHighlightedList.addAll(seeker.cast<prod.ProductDatum>());

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {}
  }

  fetchSearchProduct({
    required dynamic pageNum,
    required String userId,
    required String keyword,
  }) async {
    productSearchList.clear();
    isSearchProductProcessing.value = 'null';
    searchKeyWord.value = keyword;
    var seeker = await ApiServices().searchProduct(
      pageNum: pageNum,
      userId: userId,
      keyword: keyword,
    );

    if (seeker != false) {
      isSearchProductProcessing.value = 'yes';
      productSearchList.value = seeker.cast<prod.ProductDatum>();

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {
      isSearchProductProcessing.value = 'no';
    }
  }

  fetchSearchProductMore({
    required dynamic pageNum,
    required String userId,
    required String keyword,
  }) async {
    var seeker = await ApiServices().searchProduct(
      pageNum: pageNum,
      userId: userId,
      keyword: keyword,
    );
    if (seeker != false) {
      productSearchList.addAll(seeker.cast<prod.ProductDatum>());

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {}
  }

  fetchProductReviewRating({
    required dynamic pageNum,
    required String userId,
    required String prodId,
  }) async {
    reviewRatingList.clear();
    isReviewRatingProcessing.value = 'null';
    var seeker = await ApiServices.fetchProductReviewRating(
      pageNum: pageNum,
      userId: userId,
      prodId: prodId,
    );

    if (seeker != false) {
      isReviewRatingProcessing.value = 'yes';
      reviewRatingList.value = seeker.cast<ReviewDatum>();
    } else {
      isReviewRatingProcessing.value = 'no';
    }
  }

  fetchProductReviewRatingMore({
    required dynamic pageNum,
    required String userId,
    required String prodId,
  }) async {
    var seeker = await ApiServices.fetchProductReviewRating(
      pageNum: pageNum,
      userId: userId,
      prodId: prodId,
    );
    if (seeker != false) {
      reviewRatingList.addAll(seeker.cast<ReviewDatum>());
    } else {}
  }

  productReviewHelpFul({
    required String isHelpful,
    required String userId,
    required String prodId,
    required String reviewId,
  }) async {
    var seeker = await ApiServices.productReviewHelpFul(
      isHelpful: isHelpful,
      userId: userId,
      prodId: prodId,
      reviewId: reviewId,
    );
    if (seeker != false) {
      return true;
    } else {
      return false;
    }
  }

  productReviewFlag({
    required String flag,
    required String userId,
    required String prodId,
    required String reviewId,
  }) async {
    var seeker = await ApiServices.productReviewFlag(
      flag: flag,
      userId: userId,
      prodId: prodId,
      reviewId: reviewId,
    );
    if (seeker != false) {
      return true;
    } else {
      return false;
    }
  }

  deductWallet({
    required String amount,
    required String userId,
    required String transactionPin,
  }) async {
    var seeker = await ApiServices.deductWallet(
      amount: amount,
      userId: userId,
      transactionPin: transactionPin,
    );
    return seeker;
  }

  deductWalletFingerPrint({
    required String amount,
    required String userId,
  }) async {
    var seeker = await ApiServices.deductWalletFingerPrint(
      amount: amount,
      userId: userId,
    );
    return seeker;
  }

  fetchChatKey() async {
    var seeker = await ApiServices.chatServerKey();
    if (seeker != 'false') {
      isSecProcessing.value = 'yes';
      return seeker;
    } else {
      isSecProcessing.value = 'no';
    }
  }

  fetchColor() async {
    var seeker = await ApiServices.colorList();

    if (seeker != null) {
      isColorProcessing.value = 'yes';
      colorList.value = seeker.cast<ColorDatum>();
      // colorList.value = seeker;
      return colorList;
    } else {
      isColorProcessing.value = 'no';
    }
  }

  //StoreProduct
  fetchStoreProduct(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getStoreProducts(
      pageNum,
      user_id,
      admin_status,
    );

    if (seeker != null) {
      isStoreProductProcessing.value = 'yes';
      storeProductList.value = seeker.cast<prod.ProductDatum>();
    } else {
      isStoreProductProcessing.value = 'no';
    }
  }

  fetchStoreProductMore(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getStoreProducts(
      pageNum,
      user_id,
      admin_status,
    );
    if (seeker != null) {
      storeProductList.addAll(seeker.cast<prod.ProductDatum>());
    } else {}
  }

  deleteProd(prodId) async {
    var seeker = await ApiServices.deleteProd(prodId);
    return seeker;
  }

  deleteProdImg(imgId, prodId) async {
    bool seeker = await ApiServices.deleteProdImg(imgId, prodId);
    return seeker;
  }

  selectFeatureProdImg(imgId, prodId) async {
    bool seeker = await ApiServices.selectFeatureProdImg(imgId, prodId);
    return seeker;
  }

  editProduct({
    required String prodName,
    required String prodDesc,
    required String prodPrice,
    required String prodDiscount,
    required String prodQuantity,
    required String prodSize,
    required String prodColor,
    required String prodId,
    required String userId,
    required String expectedDay,
    required String brandName,
    required String storeLocation,
  }) async {
    var seeker = await ApiServices.editProduct(
      prodName: prodName,
      prodDesc: prodDesc,
      prodPrice: prodPrice,
      prodDiscount: prodDiscount,
      prodQuantity: prodQuantity,
      prodSize: prodSize,
      prodColor: prodColor,
      prodId: prodId,
      userId: userId,
      expectedDay: expectedDay,
      brandName: brandName,
      storeLocation: storeLocation,
    );
    if (seeker != false) {
      insertProductList.value = seeker.cast<prod.ProductDatum>();
      var checker = storeProductList.indexWhere(
        ((p) => p.prodId == insertProductList[0].prodId),
      );

      if (checker != -1) {
        storeProductList[checker].prodId = insertProductList[0].prodId;
        storeProductList[checker].prodImg = insertProductList[0].prodImg;
        storeProductList[checker].prodRating = insertProductList[0].prodRating;
        storeProductList[checker].prodRatingCounter =
            insertProductList[0].prodRatingCounter;
        storeProductList[checker].prodPrice = insertProductList[0].prodPrice;
        storeProductList[checker].prodName = insertProductList[0].prodName;
        storeProductList[checker].prodDesc = insertProductList[0].prodDesc;
        storeProductList[checker].prodStatus = insertProductList[0].prodStatus;
        storeProductList[checker].prodBunk = insertProductList[0].prodBunk;
        storeProductList[checker].catId = insertProductList[0].catId;
        storeProductList[checker].subCatId = insertProductList[0].subCatId;
        storeProductList[checker].catName = insertProductList[0].catName;
        storeProductList[checker].prodSizes = insertProductList[0].prodSizes;
        storeProductList[checker].prodColors = insertProductList[0].prodColors;
        storeProductList[checker].prodDiscount =
            insertProductList[0].prodDiscount;
        storeProductList[checker].isWish = insertProductList[0].isWish;
        storeProductList[checker].isNetworkImg =
            insertProductList[0].isNetworkImg;
        storeProductList[checker].brandName = insertProductList[0].brandName;
        storeProductList[checker].itemSold = insertProductList[0].itemSold;
        storeProductList[checker].imagesList = insertProductList[0].imagesList;

        storeProductList.refresh();
      }

      showSnackBar(
        title: 'Success',
        msg: 'Product Updated',
        backgroundColor: Colors.black,
      );
      return true;
    } else {
      showSnackBar(
        title: 'Oops',
        msg: 'Fail to update product',
        backgroundColor: Colors.black,
      );
      return false;
    }
  }

  addProduct({
    required String prodName,
    required String prodDesc,
    required String prodPrice,
    required String prodDiscount,
    required String prodQuantity,
    required String prodSize,
    required String prodColor,
    required String userId,
    required String catId,
    required String expectedDay,
    required String brandName,
    required String storeLocation,
    required File image,
  }) async {
    var status = await ApiServices.addProduct(
      prodName: prodName,
      prodDesc: prodDesc,
      prodPrice: prodPrice,
      prodDiscount: prodDiscount,
      prodQuantity: prodQuantity,
      prodSize: prodSize,
      prodColor: prodColor,
      userId: userId,
      catId: catId,
      expectedDay: expectedDay,
      brandName: brandName,
      storeLocation: storeLocation,
      image: image,
    );
    if (status != false) {
      storeProductList.addAll(status.cast<prod.ProductDatum>());
      storeProductList.refresh();

      // showSnackBar(
      //   title: 'Success',
      //   msg: 'Product Inserted',
      //   backgroundColor: Colors.black,
      // );
      return status;
    } else {
      showSnackBar(
        title: 'Oops',
        msg: 'Fail to insert product',
        backgroundColor: Colors.black,
      );
      //return false;
    }
  }

  addProductImage({
    required String userId,
    required File image,
    required String prodId,
  }) async {
    var seeker = await ApiServices.addProductImage(
      userId: userId,
      image: image,
      prodId: prodId,
    );
    if (seeker != false) {
      insertProductList.value = seeker.cast<prod.ProductDatum>();
      var checker = storeProductList.indexWhere(
        ((p) => p.prodId == insertProductList[0].prodId),
      );

      if (checker != -1) {
        storeProductList[checker].prodId = insertProductList[0].prodId;
        storeProductList[checker].prodImg = insertProductList[0].prodImg;
        storeProductList[checker].prodRating = insertProductList[0].prodRating;
        storeProductList[checker].prodRatingCounter =
            insertProductList[0].prodRatingCounter;
        storeProductList[checker].prodPrice = insertProductList[0].prodPrice;
        storeProductList[checker].prodName = insertProductList[0].prodName;
        storeProductList[checker].prodDesc = insertProductList[0].prodDesc;
        storeProductList[checker].prodStatus = insertProductList[0].prodStatus;
        storeProductList[checker].prodBunk = insertProductList[0].prodBunk;
        storeProductList[checker].catId = insertProductList[0].catId;
        storeProductList[checker].subCatId = insertProductList[0].subCatId;
        storeProductList[checker].catName = insertProductList[0].catName;
        storeProductList[checker].prodSizes = insertProductList[0].prodSizes;
        storeProductList[checker].prodColors = insertProductList[0].prodColors;
        storeProductList[checker].prodDiscount =
            insertProductList[0].prodDiscount;
        storeProductList[checker].isWish = insertProductList[0].isWish;
        storeProductList[checker].isNetworkImg =
            insertProductList[0].isNetworkImg;
        storeProductList[checker].brandName = insertProductList[0].brandName;
        storeProductList[checker].itemSold = insertProductList[0].itemSold;
        storeProductList[checker].imagesList = insertProductList[0].imagesList;

        storeProductList.refresh();
      }

      showSnackBar(
        title: 'Success',
        msg: 'Product Image added to list',
        backgroundColor: Colors.black,
      );
      return true;
    } else {
      showSnackBar(
        title: 'Oops',
        msg: 'Fail to insert image',
        backgroundColor: Colors.black,
      );
      return false;
    }
  }

  fetchProductReviewRating2({
    required dynamic pageNum,
    required String userId,
  }) async {
    // reviewRatingList.clear();
    // isReviewRatingProcessing.value = 'null';
    var seeker = await ApiServices.fetchProductReviewRating2(
      pageNum: pageNum,
      userId: userId,
    );

    if (seeker != false) {
      isStoreReviewRatingProcessing.value = 'yes';
      reviewStoreRatingList.value = seeker.cast<ReviewDatum>();
    } else {
      isStoreReviewRatingProcessing.value = 'no';
    }
  }

  fetchProductReviewRatingMore2({
    required dynamic pageNum,
    required String userId,
  }) async {
    var seeker = await ApiServices.fetchProductReviewRating2(
      pageNum: pageNum,
      userId: userId,
    );
    if (seeker != false) {
      reviewStoreRatingList.addAll(seeker.cast<ReviewDatum>());
    } else {}
  }

  replyReview({
    required String reply,
    required String reviewId,
    required String prodId,
    required String userId,
  }) async {
    var seeker = await ApiServices.replyReview(
      reply: reply,
      reviewId: reviewId,
      prodId: prodId,
      userId: userId,
    );

    if (seeker != 'false') {
      updateRatingList.value = seeker.cast<ReviewDatum>();
      var checker = reviewStoreRatingList.indexWhere(
        ((p) => p.reviewId == updateRatingList[0].reviewId),
      );

      if (checker != -1) {
        reviewStoreRatingList[checker].reviewId = updateRatingList[0].reviewId;
        reviewStoreRatingList[checker].prodId = updateRatingList[0].prodId;
        reviewStoreRatingList[checker].customerName =
            updateRatingList[0].customerName;
        reviewStoreRatingList[checker].customerImg =
            updateRatingList[0].customerImg;
        reviewStoreRatingList[checker].reviewTitle =
            updateRatingList[0].reviewTitle;
        reviewStoreRatingList[checker].reviewStatement =
            updateRatingList[0].reviewStatement;
        reviewStoreRatingList[checker].reviewStars =
            updateRatingList[0].reviewStars;
        reviewStoreRatingList[checker].reviewStars =
            updateRatingList[0].reviewStars;
        reviewStoreRatingList[checker].time = updateRatingList[0].time;
        reviewStoreRatingList[checker].day = updateRatingList[0].day;
        reviewStoreRatingList[checker].month = updateRatingList[0].month;
        reviewStoreRatingList[checker].year = updateRatingList[0].year;
        reviewStoreRatingList[checker].dateCreated =
            updateRatingList[0].dateCreated;
        reviewStoreRatingList[checker].formatDate =
            updateRatingList[0].formatDate;
        reviewStoreRatingList[checker].reviewHelpful =
            updateRatingList[0].reviewHelpful;
        reviewStoreRatingList[checker].reviewChecker =
            updateRatingList[0].reviewChecker;
        reviewStoreRatingList[checker].reviewFlag =
            updateRatingList[0].reviewFlag;
        reviewStoreRatingList[checker].replies = updateRatingList[0].replies;

        reviewStoreRatingList.refresh();

        return true;
      }
      return false;
    }
    return false;
  }

  fetchBestSellingProduct({
    required int pageNum,
    required String userId,
    required String adminStatus,
    required String cityName,
  }) async {
    isBestSellingProductProcessing.value = 'null';
    var seeker = await ApiServices.getBestProduct(
      pageNum: pageNum,
      userId: userId,
      adminStatus: adminStatus,
      cityName: cityName,
    );

    if (seeker != null) {
      isBestSellingProductProcessing.value = 'yes';
      bestSellingProductList.value = seeker.cast<prod.ProductDatum>();

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {
      isBestSellingProductProcessing.value = 'no';
    }
  }

  fetchBestSellingProductMore({
    required int pageNum,
    required String userId,
    required String adminStatus,
    required String cityName,
  }) async {
    var seeker = await ApiServices.getBestProduct(
      pageNum: pageNum,
      userId: userId,
      adminStatus: adminStatus,
      cityName: cityName,
    );
    if (seeker != null) {
      productList.addAll(seeker.cast<prod.ProductDatum>());

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {}
  }

  fetchFeatureProduct({required int pageNum, required String userId}) async {
    isFeatureProductProcessing.value = 'null';
    var seeker = await ApiServices.getFeatureProduct(
      pageNum: pageNum,
      userId: userId,
    );

    if (seeker != null) {
      isFeatureProductProcessing.value = 'yes';
      featureProductList.value = seeker.cast<prod.ProductDatum>();

      allList.addAll(seeker.cast<prod.ProductDatum>());
      allList.toSet().toList();
    } else {
      isFeatureProductProcessing.value = 'no';
    }
  }

  openStore({required String userId, required String storeLocation}) async {
    var seeker = await ApiServices.openStore(
      userId: userId,
      storeLocation: storeLocation,
    );

    if (seeker == 'done') {
      showSnackBar(
        title: 'Congratulation',
        msg:
            'Your Interest has been recorded, a customer team would follow you up shortly',
        backgroundColor: Colors.black,
        duration: const Duration(seconds: 30),
      );
      return true;
    } else if (seeker == 'try_again') {
      showSnackBar(
        title: 'Oops!',
        msg: 'Database busy, Please try again later!',
        backgroundColor: Colors.black,
      );
      return false;
    } else if (seeker == 'isSeller') {
      showSnackBar(
        title: 'Oops!',
        msg:
            'You are already a seller, hold-on while our team process your application',
        backgroundColor: Colors.black,
      );
      return false;
    } else if (seeker == 'already') {
      showSnackBar(
        title: 'Oops!',
        msg:
            'You are already initiated this request, hold-on while our team process your application',
        backgroundColor: Colors.black,
      );
      return false;
    } else {
      showSnackBar(
        title: 'Oops!',
        msg: 'Unidentified Error encountered',
        backgroundColor: Colors.black,
      );
      return false;
    }
  }

  fetchPayStackBankList() async {
    var seeker = await ApiServices.fetchPayStackBankList();
    if (seeker != null) {
      isPayStackBankListProcessing.value = 'yes';
      payStackBankList.value = seeker.data;
      // colorList.value = seeker;
      return payStackBankList;
    } else {
      isPayStackBankListProcessing.value = 'no';
    }
  }

  fetchCities() async {
    var seeker = await ApiServices.cityList();

    if (seeker != null) {
      isCityProcessing.value = 'yes';
      cityList.value = seeker.cast<CityDatum>();
      // colorList.value = seeker;
      return cityList;
    } else {
      isCityProcessing.value = 'no';
    }
  }

  updateStoreLocation({
    required String userId,
    required String storeLocation,
  }) async {
    var seeker = await ApiServices.updateStoreLocation(
      userId: userId,
      storeLocation: storeLocation,
    );

    if (seeker == 'done') {
      showSnackBar(
        title: 'Congratulation',
        msg: 'your store location has been updated.',
        backgroundColor: Colors.black,
        duration: const Duration(seconds: 30),
      );
      return true;
    } else if (seeker == 'try_again') {
      showSnackBar(
        title: 'Oops!',
        msg: 'Database busy, Please try again later!',
        backgroundColor: Colors.black,
      );
      return false;
    } else {
      showSnackBar(
        title: 'Oops!',
        msg: 'Unidentified Error encountered',
        backgroundColor: Colors.black,
      );
      return false;
    }
  }
}

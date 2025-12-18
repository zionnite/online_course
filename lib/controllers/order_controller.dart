import 'package:flutter_cart/model/cart_model.dart';
import 'package:get/get.dart';
import 'package:online_course/models/address_model.dart';
import 'package:online_course/models/orderModel.dart' as order;
import 'package:online_course/models/tracking_status_list_model.dart';
import 'package:online_course/services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OrderController extends GetxController {
  OrderController get getXID => Get.find<OrderController>();
  //

  var isOrderProcessing = 'null'.obs;
  var isStoreOrderProcessing = 'null'.obs;
  var isTrackingStatusProcessing = 'null'.obs;
  var isOrderHistoryProcessing = 'null'.obs;
  var isAddressProcessing = 'null'.obs;
  var isPaymentOrderProcessing = 'null'.obs;
  var orderList = <order.ProductDatum>[].obs;
  var orderHistoryList = <order.ProductDatum>[].obs;
  var addressList = <AddressDatum>[].obs;
  var trackingList = <TrackingListDatum>[].obs;
  var storeOrderList = <order.ProductDatum>[].obs;
  var updateOrderList = <order.ProductDatum>[].obs;
  var paymentOrderList = <order.ProductDatum>[].obs;

  String? userId;
  bool? adminStatus;
  @override
  void onInit() async {
    super.onInit();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('user_id');
    adminStatus = prefs.getBool('admin_status');
    await fetchOrderList(1, userId, adminStatus);
    await fetchOrderHistoryList(1, userId, adminStatus);
    await fetchAddressList(userId);
  }

  fetchOrderList(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getOrderProduct(
      pageNum,
      user_id,
      admin_status,
    );

    if (seeker != null) {
      isOrderProcessing.value = 'yes';
      orderList.value = seeker.cast<order.ProductDatum>();
    } else {
      isOrderProcessing.value = 'no';
    }
  }

  fetchOrderListMore(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getOrderProduct(
      pageNum,
      user_id,
      admin_status,
    );
    if (seeker != null) {
      orderList.addAll(seeker.cast<order.ProductDatum>());
    } else {}
  }

  //
  fetchOrderHistoryList(pageNum, user_id, admin_status) async {
    isOrderHistoryProcessing.value = 'null';
    var seeker = await ApiServices.getOrderHistoryProduct(
      pageNum,
      user_id,
      admin_status,
    );

    if (seeker != null) {
      isOrderHistoryProcessing.value = 'yes';
      orderHistoryList.value = seeker.cast<order.ProductDatum>();
    } else {
      isOrderHistoryProcessing.value = 'no';
    }
  }

  fetchOrderHistoryListMore(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getOrderHistoryProduct(
      pageNum,
      user_id,
      admin_status,
    );
    if (seeker != null) {
      orderHistoryList.addAll(seeker.cast<order.ProductDatum>());
    } else {}
  }
  //

  fetchAddressList(user_id) async {
    var seeker = await ApiServices.getUserAddress(user_id);

    if (seeker != null) {
      isAddressProcessing.value = 'yes';
      addressList.value = seeker.cast<AddressDatum>();
    } else {
      isAddressProcessing.value = 'no';
    }
  }

  addAddress({required String user_id, required String address}) async {
    bool seeker = await ApiServices.updateUserAddress(user_id, address);
    return seeker;
  }

  sendOrder({
    required List<CartModel> orderData,
    required String userId,
    required String amount,
  }) async {
    // print(orderData);
    String seeker = await ApiServices.sendOrder(
      orderData: orderData,
      userId: userId,
      amount: amount,
    );
    return seeker;
  }

  sendOrderPayStack({
    required List<CartModel> orderData,
    required String userId,
    required String ref,
    required String amount,
  }) async {
    // print(orderData);
    String seeker = await ApiServices.sendOrderPayStack(
      orderData: orderData,
      userId: userId,
      ref: ref,
      amount: amount,
    );
    return seeker;
  }

  updateReview({
    required String userId,
    required double rating,
    required String comment,
    required String prodId,
  }) async {
    // print(orderData);
    bool seeker = await ApiServices.updateReview(
      userId: userId,
      rating: rating,
      comment: comment,
      prodId: prodId,
    );
    return seeker;
  }

  fetchStoreOrderList(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getStoreOrderProduct(
      pageNum,
      user_id,
      admin_status,
    );

    if (seeker != null) {
      isStoreOrderProcessing.value = 'yes';
      storeOrderList.value = seeker.cast<order.ProductDatum>();
    } else {
      isStoreOrderProcessing.value = 'no';
    }
  }

  fetchStoreOrderListMore(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getStoreOrderProduct(
      pageNum,
      user_id,
      admin_status,
    );
    if (seeker != null) {
      storeOrderList.addAll(seeker.cast<order.ProductDatum>());
    } else {}
  }

  fetchTrackingStatus() async {
    var seeker = await ApiServices.trackingStatusList();

    if (seeker != null) {
      isTrackingStatusProcessing.value = 'yes';
      trackingList.value = seeker.cast<TrackingListDatum>();
      // colorList.value = seeker;
      return trackingList;
    } else {
      isTrackingStatusProcessing.value = 'no';
    }
  }

  updateTracking({
    required String trackId,
    required String trackingStatus,
    required String trackDesc,
  }) async {
    var seeker = await ApiServices.updateTracking(
      trackId: trackId,
      trackingStatus: trackingStatus,
      trackDesc: trackDesc,
    );
    if (seeker != null) {
      updateOrderList.value = seeker.cast<order.ProductDatum>();
      storeOrderList.where((s) => s.prodId == updateOrderList[0].prodId);
      var checker = storeOrderList.indexWhere(
        ((p) => p.trackingId == updateOrderList[0].trackingId),
      );

      if (checker != -1) {
        // storeOrderList.removeWhere((p) => p.trackingId == updateOrderList[0].trackingId);
        // storeOrderList.addAll(seeker.cast<order.ProductDatum>());

        storeOrderList[checker].orderId = updateOrderList[0].orderId;
        storeOrderList[checker].prodId = updateOrderList[0].prodId;
        storeOrderList[checker].prodName = updateOrderList[0].prodName;
        storeOrderList[checker].prodImg = updateOrderList[0].prodImg;
        storeOrderList[checker].prodColor = updateOrderList[0].prodColor;
        storeOrderList[checker].prodSize = updateOrderList[0].prodSize;
        storeOrderList[checker].prodQty = updateOrderList[0].prodQty;
        storeOrderList[checker].prodPrice = updateOrderList[0].prodPrice;
        storeOrderList[checker].prodSubTotal = updateOrderList[0].prodSubTotal;
        storeOrderList[checker].catId = updateOrderList[0].catId;
        storeOrderList[checker].catName = updateOrderList[0].catName;
        storeOrderList[checker].orderAddress = updateOrderList[0].orderAddress;
        storeOrderList[checker].trackingId = updateOrderList[0].trackingId;
        storeOrderList[checker].trackingOrder =
            updateOrderList[0].trackingOrder;

        storeOrderList.refresh();
      }
      return true;
    } else {
      return false;
    }
  }

  startTracking({required String orderId, required String prodId}) async {
    var seeker = await ApiServices.startTracking(
      orderId: orderId,
      prodId: prodId,
    );
    if (seeker != null) {
      updateOrderList.value = seeker.cast<order.ProductDatum>();
      var checker = storeOrderList.indexWhere(
        ((p) => p.orderId == updateOrderList[0].orderId),
      );

      if (checker != -1) {
        // storeOrderList.removeWhere((p) => p.orderId == updateOrderList[0].orderId);
        // storeOrderList.addAll(seeker.cast<order.ProductDatum>());

        storeOrderList[checker].orderId = updateOrderList[0].orderId;
        storeOrderList[checker].prodId = updateOrderList[0].prodId;
        storeOrderList[checker].prodName = updateOrderList[0].prodName;
        storeOrderList[checker].prodImg = updateOrderList[0].prodImg;
        storeOrderList[checker].prodColor = updateOrderList[0].prodColor;
        storeOrderList[checker].prodSize = updateOrderList[0].prodSize;
        storeOrderList[checker].prodQty = updateOrderList[0].prodQty;
        storeOrderList[checker].prodPrice = updateOrderList[0].prodPrice;
        storeOrderList[checker].prodSubTotal = updateOrderList[0].prodSubTotal;
        storeOrderList[checker].catId = updateOrderList[0].catId;
        storeOrderList[checker].catName = updateOrderList[0].catName;
        storeOrderList[checker].orderAddress = updateOrderList[0].orderAddress;
        storeOrderList[checker].trackingId = updateOrderList[0].trackingId;
        storeOrderList[checker].trackingOrder =
            updateOrderList[0].trackingOrder;

        storeOrderList.refresh();
      }
      return true;
    } else {
      return false;
    }
  }

  fetchPaymentOrderList(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getStoreOrderProduct(
      pageNum,
      user_id,
      admin_status,
    );

    if (seeker != null) {
      isPaymentOrderProcessing.value = 'yes';
      paymentOrderList.value = seeker.cast<order.ProductDatum>();
    } else {
      isPaymentOrderProcessing.value = 'no';
    }
  }

  fetchPaymentOrderListMore(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getStoreOrderProduct(
      pageNum,
      user_id,
      admin_status,
    );
    if (seeker != null) {
      paymentOrderList.addAll(seeker.cast<order.ProductDatum>());
    } else {}
  }

  requestPayment({required String orderId, required String prodId}) async {
    var seeker = await ApiServices.requestPayment(
      orderId: orderId,
      prodId: prodId,
    );
    if (seeker != null) {
      updateOrderList.value = seeker.cast<order.ProductDatum>();
      var checker = paymentOrderList.indexWhere(
        ((p) => p.orderId == updateOrderList[0].orderId),
      );

      if (checker != -1) {
        paymentOrderList[checker].orderId = updateOrderList[0].orderId;
        paymentOrderList[checker].prodId = updateOrderList[0].prodId;
        paymentOrderList[checker].prodName = updateOrderList[0].prodName;
        paymentOrderList[checker].prodImg = updateOrderList[0].prodImg;
        paymentOrderList[checker].prodColor = updateOrderList[0].prodColor;
        paymentOrderList[checker].prodSize = updateOrderList[0].prodSize;
        paymentOrderList[checker].prodQty = updateOrderList[0].prodQty;
        paymentOrderList[checker].prodPrice = updateOrderList[0].prodPrice;
        paymentOrderList[checker].prodSubTotal =
            updateOrderList[0].prodSubTotal;
        paymentOrderList[checker].catId = updateOrderList[0].catId;
        paymentOrderList[checker].catName = updateOrderList[0].catName;
        paymentOrderList[checker].orderAddress =
            updateOrderList[0].orderAddress;
        paymentOrderList[checker].trackingId = updateOrderList[0].trackingId;
        paymentOrderList[checker].trackingOrder =
            updateOrderList[0].trackingOrder;
        paymentOrderList[checker].requestStatus =
            updateOrderList[0].requestStatus;
        paymentOrderList[checker].paymentStatus =
            updateOrderList[0].paymentStatus;

        paymentOrderList.refresh();
      }
      return true;
    } else {
      return false;
    }
  }

  packageReceived({required String orderId, required String prodId}) async {
    var seeker = await ApiServices.packageReceived(
      orderId: orderId,
      prodId: prodId,
    );
    if (seeker != null) {
      updateOrderList.value = seeker.cast<order.ProductDatum>();
      var checker = orderList.indexWhere(
        ((p) => p.orderId == updateOrderList[0].orderId),
      );

      if (checker != -1) {
        orderList[checker].orderId = updateOrderList[0].orderId;
        orderList[checker].prodId = updateOrderList[0].prodId;
        orderList[checker].prodName = updateOrderList[0].prodName;
        orderList[checker].prodImg = updateOrderList[0].prodImg;
        orderList[checker].prodColor = updateOrderList[0].prodColor;
        orderList[checker].prodSize = updateOrderList[0].prodSize;
        orderList[checker].prodQty = updateOrderList[0].prodQty;
        orderList[checker].prodPrice = updateOrderList[0].prodPrice;
        orderList[checker].prodSubTotal = updateOrderList[0].prodSubTotal;
        orderList[checker].catId = updateOrderList[0].catId;
        orderList[checker].catName = updateOrderList[0].catName;
        orderList[checker].orderAddress = updateOrderList[0].orderAddress;
        orderList[checker].trackingId = updateOrderList[0].trackingId;
        orderList[checker].trackingOrder = updateOrderList[0].trackingOrder;
        orderList[checker].requestStatus = updateOrderList[0].requestStatus;
        orderList[checker].paymentStatus = updateOrderList[0].paymentStatus;
        orderList[checker].deliveryStatus = updateOrderList[0].deliveryStatus;

        orderList.refresh();
      }
      return true;
    } else {
      return false;
    }
  }
}

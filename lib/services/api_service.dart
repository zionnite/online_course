import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_cart/model/cart_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:online_course/app_analytic/analytics_service.dart';
import 'package:online_course/models/account_model.dart';
import 'package:online_course/models/address_model.dart';
import 'package:online_course/models/ads_slide_data_model.dart';
import 'package:online_course/models/category_model.dart';
import 'package:online_course/models/color_model.dart';
import 'package:online_course/models/orderModel.dart' as order;
import 'package:online_course/models/paystack_bank_list_model.dart';
import 'package:online_course/models/product_model.dart' as prod;
import 'package:online_course/models/review_rating_model.dart';
import 'package:online_course/models/slideing_offers_model.dart';
import 'package:online_course/models/store_location_model.dart';
import 'package:online_course/models/tracking_status_list_model.dart';
import 'package:online_course/models/wallet_model.dart';
import 'package:online_course/utils/general_util.dart';
import 'package:path/path.dart' as path;
import 'package:shared_preferences/shared_preferences.dart';

class ApiServices {
  static var client = http.Client();
  static const String _mybaseUrl = 'https://console.zeefashion.online/Api/';
  // static final String _mybaseUrl = (Platform.isAndroid) ? 'http://192.168.83.1:8888/zeeStores/Api/' : 'http://localhost:8888/zeeStores/Api/';
  static const String _mybaseUrlSec = 'http://localhost:8888/zeeStores/Api/';

  final AnalyticsService analyticsService = AnalyticsService();
  /***
   * below relife start
   */
  // static const String _mybaseUrl = baseUrl;
  // static const String _mybaseUrlSec = baseUrlSec;

  static const String _all_product = 'get_all_product';
  static const String _toggle_product = 'toggle_product';

  static const String _signup = 'signup_authorization';
  static const String _login = 'login_authorization';
  static const String _resetPassword = 'reset_password';
  static const String _get_favourite = 'get_favourite';

  static const String _update_profile = 'update_profile';
  static const String _update_profile_image = 'update_profile_image';
  static const String _update_password = 'update_password';
  static const String _update_transaction_pin = 'update_transaction_pin';
  static const String _getAccountDetails = 'get_wallet_detail';

  static const String _get_wallet_transaction = 'get_wallet_transaction';
  static const String _deleteAccount = 'delete_account';
  static const String _get_slider = 'get_slider';
  static const String _get_all_product = 'get_all_product';
  static const String _get_product = 'get_product';
  static const String _get_category = 'get_category';
  static const String _get_product_by_cat_id = 'get_product_by_cat_id';
  static const String _get_wish_product = 'get_wish_product';
  static const String _get_order_product = 'get_order_product';
  static const String _get_order_history_product = 'get_order_history_product';
  static const String _get_product_by_cat_name = 'get_product_by_cat_name';
  static const String _get_user_address = 'get_user_address';
  static const String _add_new_address = 'add_new_address';
  static const String _placeOrder = 'walletPlaceOrder';
  static const String _placeOrderPayStack = 'placeOrderPayStack';
  static const String _get_all_search_product = 'get_all_search_product';
  static const String _update_review = 'update_review';
  static const String _get_product_review_n_rating =
      'get_product_review_n_rating';
  static const String _update_reviews_helpful = 'update_reviews_helpful';
  static const String _update_reviews_flag = 'update_reviews_flag';
  static const String _deduct_wallet = 'deduct_wallet';
  static const String _deduct_wallet_finger_print =
      'deduct_wallet_finger_print';
  static const String _verify_login_pass = 'verify_login_pass';
  static const String _get_server_key = 'get_server_key';
  static const String _get_rave_public_key = 'get_rave_public_key';
  static const String _chat_server_key = 'chat_server_key';
  static const String _get_color_list = 'get_color_list';

  //store_owner
  static const String _get_store_product = 'get_store_product';
  static const String _delete_prod_img = 'delete_prod_img';
  static const String _select_feature_prod_img = 'select_feature_prod_img';
  static const String _delete_product = 'delete_product';
  static const String _edit_product = 'edit_product';
  static const String _add_product = 'add_product';
  static const String _add_product_image = 'add_product_image';
  static const String _get_product_review_n_rating_2 =
      'get_product_review_n_rating_2';
  static const String _reply_review = 'reply_review';
  static const String _get_store_order_product = 'get_store_order_product';
  static const String _get_tracking_status_list = 'get_tracking_status_list';
  static const String _update_tracking = 'update_tracking';
  static const String _start_tracking_process = 'start_tracking_process';
  static const String _request_payment = 'request_payment';
  static const String _package_received = 'package_received';
  static const String _get_feature_product = 'get_feature_product';
  static const String _get_best_product = 'get_best_product';
  static const String _get_Adslider = 'get_Adslider';
  static const String _is_seller = 'is_seller';
  static const String _store_request = 'store_request';
  static const String _update_bank_details = 'update_bank_details';
  static const String _get_city_list = 'get_city_list';
  static const String _update_store_location = 'update_store_request';

  static Future getAllProducts(var page_num, var userId) async {
    try {
      final result = await client.get(
        Uri.parse('$_mybaseUrl$_get_all_product/$page_num/$userId'),
      );
      // print(result.body);
      if (result.statusCode == 200) {
        // final data = propertyModelFromJson(result.body);
        // retur data;
        var body = result.body;
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();
          return data;
        }
      } else {
        print('could not connect to server');
      }
    } catch (ex) {
      // print(ex);
      // return showSnackBar(
      //   title: 'Oops!',
      //   msg: ex.toString(),
      //   backgroundColor: Colors.red,
      // );
    }
  }

  static Future<String> toggleLike(var userId, var propsId) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_toggle_product');

      var response = await http.post(
        uri,
        body: {'user_id': userId.toString(), 'prod_id': propsId.toString()},
      );

      if (response.statusCode == 200) {
        var body = response.body;

        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        return status;
      } else {
        return ('could not connect to server');
      }
    } catch (ex) {
      return (ex.toString());
    }
  }

  static Future<List<prod.ProductDatum?>?> getAllFav(
    var page_num,
    var userId,
  ) async {
    try {
      final result = await client.get(
        Uri.parse('$_mybaseUrl$_get_favourite/$page_num/$userId'),
      );
      // print(result.body);
      if (result.statusCode == 200) {
        // final data = propertyModelFromJson(result.body);
        // return data;

        var body = result.body;
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          var disData = j['product'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();
          return data;
        }
      } else {
        print('could not connect to server');
      }
    } catch (ex) {
      // print(ex);
      // return showSnackBar(
      //   title: 'Oops!',
      //   msg: ex.toString(),
      //   backgroundColor: Colors.red,
      // );
    }
    return null;
  }

  Future<String> signUp({
    required String userName,
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_signup');

      var response = await http.post(
        uri,
        body: {
          'user_name': userName.toString(),
          'full_name': fullName.toString(),
          'email': email.toString(),
          'phone': phone.toString(),
          'password': password.toString(),
        },
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          String userId = j['id'];

          await analyticsService.logSignUp(
            method: 'email',
            additionalParams: {
              'userId': userId,
              'full_name': fullName.toString(),
              'email': email.toString(),
              'phone': phone.toString(),
            },
          );

          await analyticsService.identifyUser(
            userId: userId,
            email: email.toString(),
            name: fullName.toString(),
          );
          return 'true';
        } else {
          String msg = j['status_msg'];
          return msg;
        }
      } else {
        return ('could not connect to server');
      }
    } catch (ex) {
      // print(ex);
      // print(ex.toString());
      return ex.toString();
    }
  }

  Future<String> login({
    required String email,
    required String password,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_login');

      var response = await http.post(
        uri,
        body: {'email': email.toString(), 'password': password.toString()},
      );
      if (response.statusCode == 200) {
        var body = response.body;

        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          SharedPreferences prefs = await SharedPreferences.getInstance();

          String user_id = j['id'];
          String user_name = j['user_name'];
          String full_name = j['full_name'];
          String email = j['email'];
          String image_name = j['image_name'];
          String status = j['user_status'];
          String phone = j['phone'];
          String age = j['age'];
          String sex = j['sex'];
          String address = j['address'];
          String date_created = j['date_created'];
          String account_name = j['account_name'];
          String account_number = j['account_number'];
          String bank_name = j['bank_name'];
          String bank_code = j['bank_code'];
          String current_balance = j['current_balance'];
          String login_status = j['login_status'];
          bool admin_status = j['admin_status'];
          String isbank_verify = j['isbank_verify'];
          String pin = j['pin'];
          String pin_set = j['pin_set'];
          String pBankName = j['p_bank_name'];
          String pAccountName = j['p_account_name'];
          String pAccountNumber = j['p_account_number'];
          String is_seller = j['is_seller'];
          String store_location = j['store_location'];

          prefs.setString('user_id', user_id);
          prefs.setString('user_name', user_name);
          prefs.setString('full_name', full_name);
          prefs.setString('email', email);
          prefs.setString('image_name', image_name);
          prefs.setString('user_status', status);
          prefs.setString('phone', phone);
          prefs.setString('age', age);
          prefs.setString('sex', sex);
          prefs.setString('address', address);
          prefs.setString('date_created', date_created);
          prefs.setString('account_name', account_name);
          prefs.setString('account_number', account_number);
          prefs.setString('bank_name', bank_name);
          prefs.setString('bank_code', bank_code);
          prefs.setString('current_balance', current_balance);
          prefs.setString('login_status', login_status);
          prefs.setBool('admin_status', admin_status);
          prefs.setString('isbank_verify', isbank_verify);
          prefs.setBool('isUserLogin', true);
          prefs.setBool('tempLoginStatus', true);
          prefs.setString('pin', pin);
          prefs.setString('pin_set', pin_set);
          prefs.setString('pBankName', pBankName);
          prefs.setString('pAccountName', pAccountName);
          prefs.setString('pAccountNumber', pAccountNumber);
          prefs.setString('isSeller', is_seller);
          prefs.setString('store_location', store_location);

          var isGuestLogin = prefs.getBool('isGuestLogin');

          // await FirebaseMessaging.instance.subscribeToTopic(user_id);
          if (isGuestLogin != null) {
            prefs.remove("isGuestLogin");
          }

          await analyticsService.logLogin(
            method: 'email',
            additionalParams: {
              'userId': user_id,
              'full_name': full_name,
              'email': email,
              'phone': phone,
            },
          );

          await analyticsService.identifyUser(
            userId: user_id.toString(),
            email: email.toString(),
            name: full_name.toString(),
          );

          return 'true';
        } else {
          String msg = j['status_msg'];
          return msg;
        }
      } else {
        return 'could not connect to server';
      }
    } catch (ex) {
      print(ex.toString());
      return ex.toString();
    }
  }

  static Future<String> resetPassword({required String email}) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_resetPassword');

      var response = await http.post(uri, body: {'email': email.toString()});
      if (response.statusCode == 200) {
        var body = response.body;

        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          return 'true';
        } else {
          String msg = j['status_msg'];
          return msg;
        }
      } else {
        return 'could not connect to server';
      }
    } catch (ex) {
      return (ex.toString());
    }
  }

  static Future<String?> updateUserBio({
    required String fullName,
    required String phone,
    // required String age,
    required String sex,
    required String my_id,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_update_profile/$my_id');

      var response = await http.post(
        uri,
        body: {
          'full_name': fullName.toString(),
          'phone': phone.toString(),
          // 'age': age.toString(),
          'sex': sex.toString(),
        },
      );
      var body = response.body;
      // print('body $body');
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          SharedPreferences prefs = await SharedPreferences.getInstance();

          String user_id = j['id'];
          String user_name = j['user_name'];
          String full_name = j['full_name'];
          String email = j['email'];
          String image_name = j['image_name'];
          String status = j['user_status'];
          String phone = j['phone'];
          String age = j['age'];
          String sex = j['sex'];
          String address = j['address'];
          String date_created = j['date_created'];
          String account_name = j['account_name'];
          String account_number = j['account_number'];
          String bank_name = j['bank_name'];
          String bank_code = j['bank_code'];
          String current_balance = j['current_balance'];
          String login_status = j['login_status'];
          bool admin_status = j['admin_status'];
          String isbank_verify = j['isbank_verify'];
          String pin = j['pin'];
          String pin_set = j['pin_set'];

          prefs.setString('user_id', user_id);
          prefs.setString('user_name', user_name);
          prefs.setString('full_name', full_name);
          prefs.setString('email', email);
          prefs.setString('image_name', image_name);
          prefs.setString('user_status', status);
          prefs.setString('phone', phone);
          prefs.setString('age', age);
          prefs.setString('sex', sex);
          prefs.setString('address', address);
          prefs.setString('date_created', date_created);
          prefs.setString('account_name', account_name);
          prefs.setString('account_number', account_number);
          prefs.setString('bank_name', bank_name);
          prefs.setString('bank_code', bank_code);
          prefs.setString('current_balance', current_balance);
          prefs.setString('login_status', login_status);
          prefs.setBool('admin_status', admin_status);
          prefs.setString('isbank_verify', isbank_verify);
          prefs.setBool('isUserLogin', true);
          prefs.setBool('tempLoginStatus', true);
          prefs.setString('pin', pin);
          prefs.setString('pin_set', pin_set);

          var isGuestLogin = prefs.getBool('isGuestLogin');
          if (isGuestLogin != null) {
            prefs.remove("isGuestLogin");
          }

          return 'true';
        } else {
          String msg = j['status'];
          return msg;
        }
      } else {
        return showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {
      return ex.toString();
      // return
      // showSnackBar(
      //   title: 'Oops!',
      //   msg: ex.toString(),
      //   backgroundColor: Colors.red,
      // );
    }
  }

  static Future uploadUserImage({
    required String userId,
    required File image,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_update_profile_image/$userId');
      var request = http.MultipartRequest('POST', uri);

      request.fields['user_id'] = userId.toString();

      var productImage = await http.MultipartFile.fromPath(
        'property_image',
        image.path,
      );
      request.files.add(productImage);

      var respond = await request.send();

      if (respond.statusCode == 200) {
        var result = await respond.stream.bytesToString();
        final j = json.decode(result) as Map<String, dynamic>;
        bool status = j['status'];

        if (status) {
          String image_name = j['image_name'];
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.setString('image_name', image_name);
          return image_name;
        }
        return false;
      } else {
        //  showSnackBar(
        //   title: 'Oops!',
        //   msg: 'could not connect to server',
        //   backgroundColor: Colors.red,
        // );
        return false;
      }
    } catch (ex) {
      // return showSnackBar(
      //   title: 'Oops!',
      //   msg: ex.toString(),
      //   backgroundColor: Colors.red,
      // );
      return false;
    }
  }

  static Future<String> updateUserPassword({
    required String userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_update_password');

      var response = await http.post(
        uri,
        body: {
          'current_password': currentPassword.toString(),
          'new_password': newPassword.toString(),
          'user_id': userId.toString(),
        },
      );
      if (response.statusCode == 200) {
        var body = response.body;

        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          return 'true';
        } else {
          String msg = j['status_msg'];
          return msg;
        }
      } else {
        return showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {
      return showSnackBar(
        title: 'Oops!',
        msg: ex.toString(),
        backgroundColor: Colors.red,
      );
    }
  }

  static Future<String> updateTransactionPin({
    required String pin,
    required String userId,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_update_transaction_pin');

      var response = await http.post(
        uri,
        body: {'pin': pin.toString(), 'user_id': userId.toString()},
      );
      if (response.statusCode == 200) {
        var body = response.body;

        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          return 'true';
        } else {
          String msg = j['status_msg'];
          return msg;
        }
      } else {
        return showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {
      return showSnackBar(
        title: 'Oops!',
        msg: ex.toString(),
        backgroundColor: Colors.red,
      );
    }
  }

  static Future getWalletDetail(var userId, var adminStatus) async {
    try {
      final result = await client.get(
        Uri.parse('$_mybaseUrl$_getAccountDetails/$userId/$adminStatus'),
      );

      if (result.statusCode == 200) {
        final data = accountModelFromJson(result.body);
        return data;
      } else {
        return showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {
      // return showSnackBar(
      //   title: 'Oops!',
      //   msg: ex.toString(),
      //   backgroundColor: Colors.red,
      // );
    }
  }

  static Future getWalletTransaction(
    var pageNum,
    var userId,
    var adminStatus,
  ) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_get_wallet_transaction/$pageNum/$userId',
      );

      var response = await http.post(
        uri,
        body: {'admin_status': adminStatus.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          var disData = j['walletData'] as List;

          final data = disData
              .map<WalletDatum>((json) => WalletDatum.fromJson(json))
              .toList();
          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future deleteAccount(var userId) async {
    try {
      final result = await client.get(
        Uri.parse('$_mybaseUrl$_deleteAccount/$userId'),
      );

      if (result.statusCode == 200) {
        final j = json.decode(result.body) as Map<String, dynamic>;
        bool status = j['status'];

        return status;
      } else {
        // return showSnackBar(
        //   title: 'Oops!',
        //   msg: 'could not connect to server',
        //   backgroundColor: Colors.red,
        // );
        return false;
      }
    } catch (ex) {
      // return showSnackBar(
      //   title: 'Oops!',
      //   msg: ex.toString(),
      //   backgroundColor: Colors.red,
      // );
      return false;
    }
  }

  static Future getSlider() async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_slider');

      var response = await http.post(uri, body: {'admin_status': ''});

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          var disData = j['slideData'] as List;

          final data = disData
              .map<SlideDatum>((json) => SlideDatum.fromJson(json))
              .toList();
          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getAllProduct({
    required int pageNum,
    required String userId,
    required String adminStatus,
    required String cityName,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_all_product/$pageNum/$userId');

      var response = await http.post(
        uri,
        body: {
          'admin_status': adminStatus.toString(),
          'city_name': cityName.toString(),
        },
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getProduct(var prodId, var userId, var adminStatus) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_product/$userId/$prodId');

      var response = await http.post(
        uri,
        body: {'admin_status': adminStatus.toString()},
      );

      var body = response.body;

      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getCategory() async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_category');

      var response = await http.post(uri, body: {'admin_status': ''});

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          var disData = j['categoryData'] as List;

          final data = disData
              .map<CategoryDatum>((json) => CategoryDatum.fromJson(json))
              .toList();
          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getCatProduct(
    var pageNum,
    var userId,
    var adminStatus,
    catId,
  ) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_get_product_by_cat_id/$pageNum/$userId/$catId',
      );

      var response = await http.post(
        uri,
        body: {'admin_status': adminStatus.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getWishProduct(var pageNum, var userId, var adminStatus) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_wish_product/$pageNum/$userId');

      var response = await http.post(
        uri,
        body: {'admin_status': adminStatus.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getOrderProduct(
    var pageNum,
    var userId,
    var adminStatus,
  ) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_order_product/$pageNum/$userId');

      var response = await http.post(
        uri,
        body: {'admin_status': adminStatus.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;
          final data = disData
              .map<order.ProductDatum>(
                (json) => order.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getOrderHistoryProduct(
    var pageNum,
    var userId,
    var adminStatus,
  ) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_get_order_history_product/$pageNum/$userId',
      );

      var response = await http.post(
        uri,
        body: {'admin_status': adminStatus.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;
          final data = disData
              .map<order.ProductDatum>(
                (json) => order.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getCatNameProduct(
    var pageNum,
    var userId,
    var adminStatus,
    catName,
  ) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_get_product_by_cat_name/$pageNum/$userId',
      );

      var response = await http.post(
        uri,
        body: {
          'admin_status': adminStatus.toString(),
          'cat_name': catName.toString(),
        },
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getUserAddress(var userId) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_user_address/$userId');

      var response = await http.post(uri, body: {'userId': userId.toString()});

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['addressData'] as List;

          final data = disData
              .map<AddressDatum>((json) => AddressDatum.fromJson(json))
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future updateUserAddress(var userId, var address) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_add_new_address/$userId');

      var response = await http.post(
        uri,
        body: {'address': address.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          return true;
        } else {
          return false;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future sendOrder({
    required List<CartModel> orderData,
    required String userId,
    required String amount,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var orderAddress = prefs.getString('orderAddress');
    try {
      final uri = Uri.parse('$_mybaseUrl$_placeOrder/$userId');

      var response = await http.post(
        uri,
        body: jsonEncode({
          "orders": orderData,
          "user_id": userId,
          "amount": amount,
          "orderAddress": orderAddress.toString(),
        }),
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];
        return status;
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return 'false';
      }
    } catch (ex) {
      return 'false';
    }
  }

  static Future sendOrderPayStack({
    required List<CartModel> orderData,
    required String userId,
    required String ref,
    required String amount,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var orderAddress = prefs.getString('orderAddress');

    try {
      final uri = Uri.parse('$_mybaseUrl$_placeOrderPayStack/$userId');

      var response = await http.post(
        uri,
        body: jsonEncode({
          "orders": orderData,
          "user_id": userId,
          "ref": ref,
          "amount": amount.toString(),
          "orderAddress": orderAddress.toString(),
        }),
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];
        return status;
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return 'false';
      }
    } catch (ex) {
      return 'false';
    }
  }

  Future searchProduct({
    required int pageNum,
    required String userId,
    required String keyword,
  }) async {
    try {
      await analyticsService.logSearch(
        searchTerm: keyword,
        additionalParams: {'userId': userId},
      );

      final uri = Uri.parse(
        '$_mybaseUrl$_get_all_search_product/$pageNum/$userId',
      );
      var response = await http.post(
        uri,
        body: {"keyword": keyword, "user_id": userId},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();
          return data;
        } else {
          return false;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future updateReview({
    required String userId,
    required double rating,
    required String comment,
    required String prodId,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_update_review/$userId');

      var response = await http.post(
        uri,
        body: {
          "comment": comment,
          "rating": rating.toString(),
          "user_id": userId,
          "prod_id": prodId,
        },
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];
        if (status == 'true') {
          return true;
        } else {
          return false;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future fetchProductReviewRating({
    required int pageNum,
    required String userId,
    required String prodId,
  }) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_get_product_review_n_rating/$pageNum/$prodId/$userId',
      );

      var response = await http.post(
        uri,
        body: {"prod_id": prodId, "user_id": userId},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        bool status = j['status'];
        if (status) {
          var disData = j['reviewData'] as List;

          final data = disData
              .map<ReviewDatum>((json) => ReviewDatum.fromJson(json))
              .toList();
          return data;
        } else {
          return false;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future productReviewHelpFul({
    required String isHelpful,
    required String userId,
    required String prodId,
    required String reviewId,
  }) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_update_reviews_helpful/$userId/$prodId/$reviewId',
      );

      var response = await http.post(
        uri,
        body: {"is_helpful": isHelpful.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];
        if (status == 'true') {
          return true;
        } else {
          return false;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future productReviewFlag({
    required String flag,
    required String userId,
    required String prodId,
    required String reviewId,
  }) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_update_reviews_flag/$userId/$prodId/$reviewId',
      );

      var response = await http.post(uri, body: {"flag": flag.toString()});

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];
        if (status == 'true') {
          return true;
        } else {
          return false;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future deductWallet({
    required String userId,
    required String amount,
    required String transactionPin,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_deduct_wallet/$userId');

      var response = await http.post(
        uri,
        body: {
          "amount": amount.toString(),
          "ref": '',
          "transactionPin": transactionPin,
        },
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];
        return status;
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future deductWalletFingerPrint({
    required String userId,
    required String amount,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_deduct_wallet_finger_print/$userId');

      var response = await http.post(
        uri,
        body: {"amount": amount.toString(), "ref": ''},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];
        return status;
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future<String> veryLoginPass({
    required String email,
    required String password,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_verify_login_pass');

      var response = await http.post(
        uri,
        body: {'email': email.toString(), 'password': password.toString()},
      );
      if (response.statusCode == 200) {
        var body = response.body;

        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          return 'true';
        } else {
          String msg = j['status_msg'];
          return msg;
        }
      } else {
        return 'could not connect to server';
      }
    } catch (ex) {
      return ex.toString();
    }
  }

  static Future<String> getPayStackKey() async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_server_key');

      var response = await http.post(uri, body: {'user_id': ''});
      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String secretKey = j['secret_key'];
        return secretKey;
      } else {
        return 'false';
      }
    } catch (ex) {
      return ex.toString();
    }
  }

  static Future<String> fetchRaveApiKey() async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_rave_public_key');

      var response = await http.post(uri, body: {'user_id': ''});
      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String secretKey = j['secret_key'];
        return secretKey;
      } else {
        return 'false';
      }
    } catch (ex) {
      return ex.toString();
    }
  }

  static Future<String> chatServerKey() async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_chat_server_key');

      var response = await http.post(uri, body: {'user_id': ''});
      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String secretKey = j['secret_key'];
        return secretKey;
      } else {
        return 'false';
      }
    } catch (ex) {
      return ex.toString();
    }
  }

  static Future colorList() async {
    try {
      final result = await client.get(Uri.parse('$_mybaseUrl$_get_color_list'));
      var body = result.body;
      if (result.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['colorData'] as List;

          final data = disData
              .map<ColorDatum>((json) => ColorDatum.fromJson(json))
              .toList();
          return data;
        }
      } else {
        print('could not connect to server');
      }
    } catch (ex) {
      // print(ex);
      // return showSnackBar(
      //   title: 'Oops!',
      //   msg: ex.toString(),
      //   backgroundColor: Colors.red,
      // );
    }
  }

  //StoreOwner

  static Future getStoreProducts(
    var pageNum,
    var userId,
    var adminStatus,
  ) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_store_product/$pageNum/$userId');

      var response = await http.post(
        uri,
        body: {'admin_status': adminStatus.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();
          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future deleteProd(var prodId) async {
    try {
      final result = await client.get(
        Uri.parse('$_mybaseUrl$_delete_product/$prodId'),
      );

      if (result.statusCode == 200) {
        final j = json.decode(result.body) as Map<String, dynamic>;
        bool status = j['status'];

        return status;
      } else {
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future deleteProdImg(var imgId, var prodId) async {
    try {
      final result = await client.get(
        Uri.parse('$_mybaseUrl$_delete_prod_img/$imgId/$prodId'),
      );

      if (result.statusCode == 200) {
        final j = json.decode(result.body) as Map<String, dynamic>;
        bool status = j['status'];

        return status;
      } else {
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future selectFeatureProdImg(var imgId, var prodId) async {
    try {
      final result = await client.get(
        Uri.parse('$_mybaseUrl$_select_feature_prod_img/$imgId/$prodId'),
      );

      if (result.statusCode == 200) {
        final j = json.decode(result.body) as Map<String, dynamic>;
        bool status = j['status'];

        return status;
      } else {
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future editProduct({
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
    try {
      final uri = Uri.parse('$_mybaseUrl$_edit_product/$userId');

      var response = await http.post(
        uri,
        body: {
          'prod_name': prodName.toString(),
          'prod_desc': prodDesc.toString(),
          'prod_price': prodPrice.toString(),
          'prod_discount': prodDiscount.toString(),
          'prod_qty': prodQuantity.toString(),
          'prod_size': prodSize.toString(),
          'prod_color': prodColor.toString(),
          'prod_id': prodId.toString(),
          'expected_day': expectedDay.toString(),
          'brand_name': brandName.toString(),
          'store_location': storeLocation.toString(),
        },
      );
      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();
          return data;
        }
      } else {
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  // static Future addProduct({
  //   required String prodName,
  //   required String prodDesc,
  //   required String prodPrice,
  //   required String prodDiscount,
  //   required String prodQuantity,
  //   required String prodSize,
  //   required String prodColor,
  //   required String userId,
  //   required String catId,
  // }) async {
  //   try {
  //     final uri = Uri.parse('$_mybaseUrl$_add_product/$userId');
  //     var request = http.MultipartRequest('POST', uri);
  //
  //     request.fields['prod_name'] = prodName.toString();
  //     request.fields['prod_desc'] = prodDesc.toString();
  //     request.fields['prod_price'] = prodPrice.toString();
  //     request.fields['prod_discount'] = prodDiscount.toString();
  //     request.fields['prod_qty'] = prodQuantity.toString();
  //     request.fields['prod_size'] = prodSize.toString();
  //     request.fields['prod_color'] = prodColor.toString();
  //     request.fields['user_id'] = userId.toString();
  //     request.fields['cat_id'] = catId.toString();
  //
  //     var productImage = await http.MultipartFile.fromPath('property_image', image.path);
  //     request.files.add(productImage);
  //
  //     var respond = await request.send();
  //
  //     if (respond.statusCode == 200) {
  //       var result = await respond.stream.bytesToString();
  //
  //       final j = json.decode(result) as Map<String, dynamic>;
  //       bool status = j['status'];
  //       if (status) {
  //         var disData = j['productData'] as List;
  //
  //         final data = disData.map<prod.ProductDatum>((json) => prod.ProductDatum.fromJson(json)).toList();
  //         return data;
  //       }
  //
  //       return false;
  //     } else {
  //       return false;
  //     }
  //   } catch (ex) {
  //     return false;
  //   }
  // }

  static Future addProductReal({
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
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_add_product/$userId');

      var response = await http.post(
        uri,
        body: {
          'prod_name': prodName.toString(),
          'prod_desc': prodDesc.toString(),
          'prod_price': prodPrice.toString(),
          'prod_discount': prodDiscount.toString(),
          'prod_qty': prodQuantity.toString(),
          'prod_size': prodSize.toString(),
          'prod_color': prodColor.toString(),
          'user_id': userId.toString(),
          'cat_id': catId.toString(),
          'expected_day': expectedDay.toString(),
          'brand_name': brandName.toString(),
          'store_location': storeLocation.toString(),
        },
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];

        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future addProduct2({
    required String prodName,
    required String prodDesc,
    required String prodPrice,
    required String prodDiscount,
    required String prodQuantity,
    required String prodSize,
    required String prodColor,
    required String userId,
    required File image,
    required String catId,
    required String expectedDay,
    required String brandName,
    required String storeLocation,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_add_product/$userId');
      var request = http.MultipartRequest('POST', uri);

      request.fields['prod_name'] = prodName.toString();
      request.fields['prod_desc'] = prodDesc.toString();
      request.fields['prod_price'] = prodPrice.toString();
      request.fields['prod_discount'] = prodDiscount.toString();
      request.fields['prod_qty'] = prodQuantity.toString();
      request.fields['prod_size'] = prodSize.toString();
      request.fields['prod_color'] = prodColor.toString();
      request.fields['user_id'] = userId.toString();
      request.fields['cat_id'] = catId.toString();

      request.fields['expected_day'] = expectedDay.toString();
      request.fields['brand_name'] = brandName.toString();
      request.fields['store_location'] = storeLocation.toString();

      var productImage = await http.MultipartFile.fromPath(
        'property_image',
        image.path,
      );
      request.files.add(productImage);

      var respond = await request.send();

      if (respond.statusCode == 200) {
        var result = await respond.stream.bytesToString();

        final j = json.decode(result) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();
          return data;
        }

        return false;
      } else {
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future<dynamic> addProduct({
    required String prodName,
    required String prodDesc,
    required String prodPrice,
    required String prodDiscount,
    required String prodQuantity,
    required String prodSize,
    required String prodColor,
    required String userId,
    required File image,
    required String catId,
    required String expectedDay,
    required String brandName,
    required String storeLocation,
  }) async {
    try {
      // Validate image file
      if (!image.existsSync()) {
        // print('Image file does not exist at path: ${image.path}');
        return false;
      }

      final fileSize = await image.length();
      if (fileSize == 0) {
        // print('Image file is empty: ${image.path}');
        return false;
      }

      // Validate image can be read
      try {
        final bytes = await image.readAsBytes();
      } catch (e) {
        return false;
      }

      // Create a custom HTTP client with longer timeout
      final client = http.Client();
      final uri = Uri.parse('$_mybaseUrl$_add_product/$userId');

      try {
        var request = http.MultipartRequest('POST', uri);

        // Add all fields
        request.fields['prod_name'] = prodName.toString();
        request.fields['prod_desc'] = prodDesc.toString();
        request.fields['prod_price'] = prodPrice.toString();
        request.fields['prod_discount'] = prodDiscount.toString();
        request.fields['prod_qty'] = prodQuantity.toString();
        request.fields['prod_size'] = prodSize.toString();
        request.fields['prod_color'] = prodColor.toString();
        request.fields['user_id'] = userId.toString();
        request.fields['cat_id'] = catId.toString();
        request.fields['expected_day'] = expectedDay.toString();
        request.fields['brand_name'] = brandName.toString();
        request.fields['store_location'] = storeLocation.toString();

        // Add image with proper content type detection
        final fileExtension = path.extension(image.path).toLowerCase();
        String contentType;

        if (fileExtension == '.jpg' || fileExtension == '.jpeg') {
          contentType = 'image/jpeg';
        } else if (fileExtension == '.png') {
          contentType = 'image/png';
        } else if (fileExtension == '.gif') {
          contentType = 'image/gif';
        } else {
          contentType = 'application/octet-stream';
        }

        var productImage = await http.MultipartFile.fromPath(
          'property_image',
          image.path,
          contentType: MediaType.parse(contentType),
        );

        request.files.add(productImage);

        // Send the request with a longer timeout

        final streamedResponse = await request.send().timeout(
          Duration(minutes: 2),
          onTimeout: () {
            throw TimeoutException('The request timed out');
          },
        );

        var result = await streamedResponse.stream.bytesToString();

        if (streamedResponse.statusCode == 200) {
          try {
            final j = json.decode(result) as Map<String, dynamic>;
            bool status = j['status'];

            if (status) {
              var disData = j['productData'] as List;
              final data = disData
                  .map<prod.ProductDatum>(
                    (json) => prod.ProductDatum.fromJson(json),
                  )
                  .toList();
              return data;
            } else {
              return false;
            }
          } catch (e) {
            return false;
          }
        } else {
          return false;
        }
      } finally {
        client.close();
      }
    } catch (ex) {
      return false;
    }
  }

  static Future addProductImage2({
    required String userId,
    required File image,
    required String prodId,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_add_product_image/$userId');
      var request = http.MultipartRequest('POST', uri);

      request.fields['user_id'] = userId.toString();
      request.fields['prod_id'] = prodId.toString();

      var productImage = await http.MultipartFile.fromPath(
        'property_image',
        image.path,
      );
      request.files.add(productImage);

      var respond = await request.send();

      if (respond.statusCode == 200) {
        var result = await respond.stream.bytesToString();

        final j = json.decode(result) as Map<String, dynamic>;
        bool status = j['status'];
        String message = j['message'];

        print('Status $status');
        print('Message $message');
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();
          return data;
        }
        return false;
      } else {
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future<dynamic> addProductImage({
    required String userId,
    required File image,
    required String prodId,
  }) async {
    try {
      // Validate image file
      if (!image.existsSync()) {
        //print('Image file does not exist at path: ${image.path}');
        return false;
      }

      final fileSize = await image.length();
      if (fileSize == 0) {
        // print('Image file is empty: ${image.path}');
        return false;
      }

      // Log detailed information
      // print('Uploading image: ${image.path}');
      // print('File size: ${(fileSize / 1024 / 1024).toStringAsFixed(2)} MB');

      // Validate image can be read
      try {
        final bytes = await image.readAsBytes();
        // print('Successfully read ${bytes.length} bytes from file');
      } catch (e) {
        // print('Error reading image file: $e');
        return false;
      }

      // Create a custom HTTP client with longer timeout
      final client = http.Client();
      final uri = Uri.parse('$_mybaseUrl$_add_product_image/$userId');

      try {
        // print('Creating multipart request to: $uri');
        var request = http.MultipartRequest('POST', uri);

        // Add fields
        request.fields['user_id'] = userId.toString();
        request.fields['prod_id'] = prodId.toString();

        // print('Added fields: user_id=$userId, prod_id=$prodId');

        // Add image with proper content type detection
        final fileExtension = path.extension(image.path).toLowerCase();
        String contentType;

        if (fileExtension == '.jpg' || fileExtension == '.jpeg') {
          contentType = 'image/jpeg';
        } else if (fileExtension == '.png') {
          contentType = 'image/png';
        } else if (fileExtension == '.gif') {
          contentType = 'image/gif';
        } else {
          contentType = 'application/octet-stream';
        }

        // print('Adding file to request with content type: $contentType');

        var productImage = await http.MultipartFile.fromPath(
          'property_image',
          image.path,
          contentType: MediaType.parse(contentType),
        );

        // print('Created MultipartFile: name=${productImage.filename}, length=${productImage.length}');
        request.files.add(productImage);

        // Send the request with a longer timeout
        // print('Sending request...');
        final streamedResponse = await request.send().timeout(
          Duration(minutes: 2),
          onTimeout: () {
            print('Request timed out after 2 minutes');
            throw TimeoutException('The request timed out');
          },
        );

        // print('Response received with status code: ${streamedResponse.statusCode}');
        // print('Response headers: ${streamedResponse.headers}');

        var result = await streamedResponse.stream.bytesToString();
        // print('Response body: $result');

        if (streamedResponse.statusCode == 200) {
          try {
            final j = json.decode(result) as Map<String, dynamic>;
            bool status = j['status'];

            if (status) {
              // print('Upload successful, processing response data');
              var disData = j['productData'] as List;
              final data = disData
                  .map<prod.ProductDatum>(
                    (json) => prod.ProductDatum.fromJson(json),
                  )
                  .toList();
              return data;
            } else {
              // print('Server returned status=false: ${j['message'] ?? 'No error message provided'}');
              return false;
            }
          } catch (e) {
            // print('Error parsing JSON response: $e');
            return false;
          }
        } else {
          // print('Failed with status code: ${streamedResponse.statusCode}');
          return false;
        }
      } finally {
        client.close();
      }
    } catch (ex) {
      // print('Exception during image upload: $ex');
      return false;
    }
  }

  static Future fetchProductReviewRating2({
    required int pageNum,
    required String userId,
  }) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_get_product_review_n_rating_2/$pageNum/$userId',
      );

      var response = await http.post(uri, body: {"user_id": userId});

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        bool status = j['status'];
        if (status) {
          var disData = j['reviewData'] as List;

          final data = disData
              .map<ReviewDatum>((json) => ReviewDatum.fromJson(json))
              .toList();
          return data;
        } else {
          return false;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (ex) {
      return false;
    }
  }

  static Future replyReview({
    required String reply,
    required String reviewId,
    required String prodId,
    required String userId,
  }) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_reply_review/$reviewId/$prodId/$userId',
      );
      var response = await http.post(uri, body: {"reply": reply});

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];
        if (status == 'true') {
          var disData = j['reviewData'] as List;

          final data = disData
              .map<ReviewDatum>((json) => ReviewDatum.fromJson(json))
              .toList();
          return data;
        }
      } else {
        return 'false';
      }
    } catch (ex) {
      return 'false';
    }
  }

  static Future getStoreOrderProduct(
    var pageNum,
    var userId,
    var adminStatus,
  ) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_get_store_order_product/$pageNum/$userId',
      );

      var response = await http.post(
        uri,
        body: {'admin_status': adminStatus.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;
          final data = disData
              .map<order.ProductDatum>(
                (json) => order.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future trackingStatusList() async {
    try {
      final result = await client.get(
        Uri.parse('$_mybaseUrl$_get_tracking_status_list'),
      );
      var body = result.body;
      if (result.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['trackingListData'] as List;

          final data = disData
              .map<TrackingListDatum>(
                (json) => TrackingListDatum.fromJson(json),
              )
              .toList();
          return data;
        }
      } else {
        print('could not connect to server');
      }
    } catch (ex) {
      // print(ex);
      // return showSnackBar(
      //   title: 'Oops!',
      //   msg: ex.toString(),
      //   backgroundColor: Colors.red,
      // );
    }
  }

  static Future updateTracking({
    required String trackId,
    required String trackingStatus,
    required String trackDesc,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_update_tracking/$trackId');

      var response = await http.post(
        uri,
        body: {
          "track_status": trackingStatus,
          "track_desc": trackDesc.toString(),
        },
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];

        if (status == 'true') {
          var disData = j['productData'] as List;
          final data = disData
              .map<order.ProductDatum>(
                (json) => order.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {}
    } catch (ex) {}
  }

  static Future startTracking({
    required String orderId,
    required String prodId,
  }) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_start_tracking_process/$orderId/$prodId',
      );

      var response = await http.post(
        uri,
        body: {"orderId": orderId, "prodId": prodId.toString()},
      );

      var body = response.body;

      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];

        if (status == 'true') {
          var disData = j['productData'] as List;
          final data = disData
              .map<order.ProductDatum>(
                (json) => order.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {}
    } catch (ex) {}
  }

  static Future requestPayment({
    required String orderId,
    required String prodId,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_request_payment/$orderId/$prodId');

      var response = await http.post(
        uri,
        body: {"orderId": orderId, "prodId": prodId.toString()},
      );

      var body = response.body;

      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];

        if (status == 'true') {
          var disData = j['productData'] as List;
          final data = disData
              .map<order.ProductDatum>(
                (json) => order.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {}
    } catch (ex) {}
  }

  static Future packageReceived({
    required String orderId,
    required String prodId,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_package_received/$orderId/$prodId');

      var response = await http.post(
        uri,
        body: {"orderId": orderId, "prodId": prodId.toString()},
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;

        String status = j['status'];

        if (status == 'true') {
          var disData = j['productData'] as List;
          final data = disData
              .map<order.ProductDatum>(
                (json) => order.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {}
    } catch (ex) {}
  }

  static Future getBestProduct({
    required int pageNum,
    required String userId,
    required String adminStatus,
    required String cityName,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_best_product/$pageNum/$userId');

      var response = await http.post(
        uri,
        body: {
          'admin_status': adminStatus.toString(),
          'city_name': cityName.toString(),
        },
      );

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getFeatureProduct({
    required int pageNum,
    required String userId,
  }) async {
    try {
      final uri = Uri.parse(
        '$_mybaseUrl$_get_feature_product/$pageNum/$userId',
      );

      var response = await http.post(uri, body: {'admin_status': ''});

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['productData'] as List;

          final data = disData
              .map<prod.ProductDatum>(
                (json) => prod.ProductDatum.fromJson(json),
              )
              .toList();

          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {}
  }

  static Future getAdSlider() async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_get_Adslider');

      var response = await http.post(uri, body: {'admin_status': ''});

      var body = response.body;
      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          var disData = j['adSlideData'] as List;

          final data = disData
              .map<AdSlideDatum>((json) => AdSlideDatum.fromJson(json))
              .toList();
          return data;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
      }
    } catch (ex) {
      print(ex.toString());
    }
  }

  static Future<String> checkIfSeller({required String userId}) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_is_seller/$userId');

      var response = await http.post(uri, body: {'user_id': ''});

      var body = response.body;

      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String isSeller = j['is_seller'];

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('isSeller', isSeller);
        return 'true';
      } else {
        return 'false';
      }
    } catch (ex) {
      return ex.toString();
    }
  }

  static Future<String> openStore({
    required String userId,
    required String storeLocation,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_store_request/$userId');

      var response = await http.post(
        uri,
        body: {'user_id': userId, 'store_location': storeLocation},
      );

      var body = response.body;

      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];

        return status;
      } else {
        return 'false';
      }
    } catch (ex) {
      return ex.toString();
    }
  }

  static Future<PayStackBankListModel?> fetchPayStackBankList() async {
    try {
      final result = await client.get(
        Uri.parse(
          'https://api.paystack.co/bank?country=nigeria&perPage=200&currency=NGN',
        ),
      );
      var body = result.body;
      if (result.statusCode == 200) {
        final PayStackBankListModel data = payStackBankListModelFromJson(body);
        return data;
      } else {
        return null;
      }
    } catch (ex) {
      return null;
    }
  }

  static Future<String> updateUserBankDetails({
    required String userId,
    required String accountName,
    required String accountNumber,
    required String bankName,
    required String bankCode,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_update_bank_details');

      var response = await http.post(
        uri,
        body: {
          'user_id': userId.toString(),
          'account_name': accountName.toString(),
          'account_number': accountNumber.toString(),
          'bank_name': bankName.toString(),
          'bank_code': bankCode.toString(),
        },
      );
      if (response.statusCode == 200) {
        var body = response.body;

        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];
        if (status == 'success') {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.setString('account_name', accountName);
          prefs.setString('account_number', accountNumber);
          prefs.setString('bank_name', bankName);
          prefs.setString('bank_code', bankCode);
          prefs.setString('isbank_verify', 'yes');
          return 'true';
        } else {
          String msg = j['status_msg'];
          return msg;
        }
      } else {
        showSnackBar(
          title: 'Oops!',
          msg: 'could not connect to server',
          backgroundColor: Colors.red,
        );
        return 'failed';
      }
    } catch (ex) {
      showSnackBar(
        title: 'Oops!',
        msg: ex.toString(),
        backgroundColor: Colors.red,
      );
      return ex.toString();
    }
  }

  static Future cityList() async {
    try {
      final result = await client.get(Uri.parse('$_mybaseUrl$_get_city_list'));
      var body = result.body;

      if (result.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        bool status = j['status'];
        if (status) {
          var disData = j['cityData'] as List;

          final data = disData
              .map<CityDatum>((json) => CityDatum.fromJson(json))
              .toList();
          return data;
        }
      } else {
        print('could not connect to server');
      }
    } catch (ex) {
      // print(ex);
      // return showSnackBar(
      //   title: 'Oops!',
      //   msg: ex.toString(),
      //   backgroundColor: Colors.red,
      // );
    }
  }

  static Future<String> updateStoreLocation({
    required String userId,
    required String storeLocation,
  }) async {
    try {
      final uri = Uri.parse('$_mybaseUrl$_update_store_location/$userId');

      var response = await http.post(
        uri,
        body: {'user_id': userId, 'store_location': storeLocation},
      );

      var body = response.body;

      if (response.statusCode == 200) {
        final j = json.decode(body) as Map<String, dynamic>;
        String status = j['status'];

        return status;
      } else {
        return 'false';
      }
    } catch (ex) {
      return ex.toString();
    }
  }
}

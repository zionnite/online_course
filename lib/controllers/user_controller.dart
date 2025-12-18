import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_course/services/api_service.dart';
import 'package:online_course/utils/general_util.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/account_model.dart';

class UserController extends GetxController {
  UserController get getXID => Get.find<UserController>();
  var accountStatusCounter = <AccountModel>[].obs;
  var isDashboardProcessing = 'null'.obs;

  String? userId;

  initStateData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var userId1 = prefs.getString('user_id') ?? "0";

    userId = userId1;
    await checkIfSeller(userId: userId!);
  }

  @override
  void onInit() async {
    super.onInit();
    initStateData();
  }

  Future<bool> signUp({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    String? msg;

    var userName = getNameFromEmail(email);
    String status = await ApiServices().signUp(
      userName: userName,
      fullName: fullName,
      email: email,
      phone: phone,
      password: password,
    );
    if (status == 'true') {
      msg = 'Account Creation was successful...';
      showSnackBar(
        title: 'Account Creation',
        msg: msg,
        backgroundColor: Colors.black,
      );
      return true;
    } else {
      msg = '';
      showSnackBar(
        title: 'Account Creation',
        msg: status,
        backgroundColor: Colors.black,
      );
      return false;
    }
  }

  Future<bool> login({required String email, required String password}) async {
    String? msg;
    String status = await ApiServices().login(email: email, password: password);
    if (status == 'true') {
      msg = 'Login Successful...';
      showSnackBar(title: 'Success', msg: msg, backgroundColor: Colors.black);
      return true;
    } else {
      msg = '';
      showSnackBar(title: 'Oops', msg: status, backgroundColor: Colors.black);
      return false;
    }
  }

  Future<bool> resetPassword({required String email}) async {
    String? msg;
    String status = await ApiServices.resetPassword(email: email);
    if (status == 'true') {
      msg =
          'An Email has been Sent to the provided email for further instruction!...';
      showSnackBar(
        title: 'Congratulation',
        msg: msg,
        backgroundColor: Colors.black,
      );
      return true;
    } else {
      msg = '';
      showSnackBar(title: 'Oops', msg: status, backgroundColor: Colors.black);
      return false;
    }
  }

  Future updateUserBio({
    required String fullName,
    //required String email,
    required String phone,
    // required String age,
    // required String address,
    required String sex,
    required String my_id,
  }) async {
    String? msg;
    String? status = await ApiServices.updateUserBio(
      fullName: fullName,
      phone: phone,
      // age: age,
      sex: sex,
      my_id: my_id,
    );
    if (status == 'true') {
      msg = 'Update Successful...';
      showSnackBar(title: 'Success', msg: msg, backgroundColor: Colors.black);
      return true;
    } else {
      msg = 'Could not update Profile';
      showSnackBar(title: 'Oops', msg: msg, backgroundColor: Colors.black);
      return status;
    }
  }

  uploadImage(var userId, File imageName) async {
    var status = await ApiServices.uploadUserImage(
      userId: userId,
      image: imageName,
    );

    String? msg;

    if (status != true) {
      msg = 'Image Uploaded';
      //showSnackBar(title: 'Product', msg: msg, backgroundColor: Colors.black);

      return status;
    } else {
      return false;
    }
  }

  Future updateUserPassword({
    required String userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    String? msg;
    String status = await ApiServices.updateUserPassword(
      userId: userId,
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
    if (status == 'true') {
      return true;
    } else {
      return status;
    }
  }

  Future<bool> updateTransactionPin({
    required String pin,
    required String userId,
  }) async {
    String? msg;
    String status = await ApiServices.updateTransactionPin(
      pin: pin,
      userId: userId,
    );
    if (status == 'true') {
      msg = 'Your Pin for Transaction has been updated...';
      //showSnackBar(title: 'Congratulation', msg: msg, backgroundColor: Colors.black);
      return true;
    } else {
      msg = '';
      //showSnackBar(title: 'Oops', msg: status, backgroundColor: Colors.black);
      return false;
    }
  }

  void logoutUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove("isUserLogin");
    prefs.remove("user_id");
    prefs.remove("user_name");
    prefs.remove("full_name");
    prefs.remove("email");
    prefs.remove("image_name");
    prefs.remove("user_status");
    prefs.remove("phone");
    prefs.remove("age");
    prefs.remove("sex");
    prefs.remove("address");
    prefs.remove("date_created");
    prefs.remove("account_name");
    prefs.remove("account_number");
    prefs.remove("bank_name");
    prefs.remove("bank_code");
    prefs.remove("current_balance");
    prefs.remove("prop_counter");
    prefs.remove("admin_status");
    prefs.remove("isbank_verify");
    prefs.remove("login_status");
    prefs.remove("isGuestLogin");
    prefs.remove("pBankName");
    prefs.remove("pAccountName");
    prefs.remove("pAccountNumber");
    prefs.remove("isSeller");

    // prefs.remove("fingerprintAuth");
    // prefs.remove("lockPin");

    // Get.offAll(() => const Login());
  }

  deleteAccount(var userId) async {
    bool seeker = await ApiServices.deleteAccount(userId);
    if (seeker) {
      String msg =
          'Click the email sent to you to remove your account from our database';
      showSnackBar(
        title: 'We are sad to see you go',
        msg: msg,
        backgroundColor: Colors.black,
        duration: const Duration(seconds: 30),
      );
      //logoutUser();
      return true;
    } else {
      String msg = 'Could not perform operation, please try again later!';
      showSnackBar(title: 'Oops!', msg: msg, backgroundColor: Colors.black);
      return false;
    }
  }

  Future<bool> verifyLoginPass({
    required String email,
    required String password,
  }) async {
    String? msg;
    String status = await ApiServices.veryLoginPass(
      email: email,
      password: password,
    );
    if (status == 'true') {
      return true;
    } else {
      msg = '';
      showSnackBar(title: 'Oops', msg: status, backgroundColor: Colors.black);
      return false;
    }
  }

  checkIfSeller({required String userId}) async {
    await ApiServices.checkIfSeller(userId: userId);
  }

  Future updateUserBankDetails({
    required String userId,
    required String accountName,
    required String accountNumber,
    required String bankName,
    required String bankCode,
  }) async {
    String status = await ApiServices.updateUserBankDetails(
      userId: userId,
      accountName: accountName,
      accountNumber: accountNumber,
      bankName: bankName,
      bankCode: bankCode,
    );
    if (status == 'true') {
      return true;
    } else {
      return status;
    }
  }
}

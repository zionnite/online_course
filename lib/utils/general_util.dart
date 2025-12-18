import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:giffy_dialog/giffy_dialog.dart';

String getNameFromEmail(String email) {
  return email.split('@')[0];
}

showSnackBar({
  required String title,
  required String msg,
  required Color backgroundColor,
  Duration duration = const Duration(seconds: 3),
}) {
  Get.snackbar(
    title,
    msg,
    backgroundColor: backgroundColor,
    colorText: Colors.white,
    snackPosition: SnackPosition.BOTTOM,
    duration: duration,
    // duration:
  );
}

displayBottomSheetFeedback({
  required BuildContext context,
  required String title,
  required String desc,
  required String image_name,
  required VoidCallback onTap,
  required VoidCallback onTapCancel,
}) {
  showModalBottomSheet(
    context: context,
    clipBehavior: Clip.antiAlias,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(40),
      ),
    ),
    builder: (BuildContext context) {
      return GiffyBottomSheet.image(
        Image.asset(
          image_name,
          height: 150,
          // fit: BoxFit.cover,
        ),
        title: Text(
          title,
          textAlign: TextAlign.center,
        ),
        content: Container(
          width: MediaQuery.of(context).size.width,
          child: Text(
            desc,
            textAlign: TextAlign.center,
          ),
        ),
        actions: [
          TextButton(
            onPressed: onTapCancel,
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: onTap,
            child: const Text('OK'),
          ),
        ],
      );
    },
  );
}

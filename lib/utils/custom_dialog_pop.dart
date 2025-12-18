import 'package:flutter/material.dart';
import "package:flutter/src/widgets/image.dart" as img;
import 'package:get/get.dart';
import 'package:giffy_dialog/giffy_dialog.dart';

import 'custom_colors.dart';

class CustomDialogPop {
  confirmExistPage({required VoidCallback onClick}) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return GiffyDialog.image(
          img.Image.asset(
            "assets/images/zee_logo_white_trans.png",
            height: 80,
            width: 80,
          ),
          title: const Text('Confirm Action', textAlign: TextAlign.center),
          content: const Text(
            'Are you sure you want to exit App?',
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, 'CANCEL'),
              child: const Text('CANCEL'),
            ),
            TextButton(onPressed: onClick, child: const Text('Yes')),
          ],
        );
      },
    );
  }

  confirmDialog({
    required VoidCallback onClick,
    required String title,
    required String message,
  }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return GiffyDialog.image(
          img.Image.asset(
            "assets/images/empty_cart.png",
            height: 80,
            width: 80,
          ),
          title: Text(title, textAlign: TextAlign.center),
          content: Text(message, textAlign: TextAlign.center),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, 'CANCEL'),
              child: const Text('CANCEL'),
            ),
            TextButton(onPressed: onClick, child: const Text('Ok')),
          ],
        );
      },
    );
  }

  confirmDialogBottom({
    required VoidCallback onClick,
    required String title,
    required String message,
    required bool isGif,
  }) {
    showModalBottomSheet(
      backgroundColor: colorWhite,
      context: Get.context!,
      clipBehavior: Clip.antiAlias,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (BuildContext context) {
        return GiffyBottomSheet.image(
          (isGif)
              ? img.Image.asset(
                  "assets/images/cart_in_basket.gif",
                  height: 200,
                  width: 200,
                )
              : img.Image.asset(
                  "assets/images/empty_cart.png",
                  height: 200,
                  width: 200,
                ),
          title: Text(title, textAlign: TextAlign.center),
          content: Container(
            // height: 100,
            color: Colors.transparent,
            width: MediaQuery.of(context).size.width,
            child: Text(message, textAlign: TextAlign.center),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, 'CANCEL'),
              child: const Text('CANCEL'),
            ),
            TextButton(onPressed: onClick, child: const Text('OK')),
          ],
        );
      },
    );
  }
}

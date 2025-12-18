import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';

class AppLinksDeepLink {
  AppLinksDeepLink._privateConstructor();

  static final AppLinksDeepLink _instance =
      AppLinksDeepLink._privateConstructor();

  static AppLinksDeepLink get instance => _instance;

  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  Future<void> initDeepLinks() async {
    // print('Deep-Initial');
    // Check initial link if app was in cold state (terminated)
    final appLink = await _appLinks.getInitialLink();
    if (appLink != null) {
      var uri = Uri.parse(appLink.toString());
      var pathName = uri.pathSegments[0];

      if (pathName == 'viewProduct') {
        var prodId = uri.queryParameters["prodId"];
        // Get.to(() => DetailScreenTwo(prodId: prodId));
      }
      //Get.to(() => const Login());
    }

    // Handle link when app is in warm state (front or background)
    _linkSubscription = _appLinks.uriLinkStream.listen(
      (uriValue) {
        // print('Deep-Warm');
        var pathName = uriValue.pathSegments[0];

        if (pathName == 'viewProduct') {
          var prodId = uriValue.queryParameters["prodId"];
          // Get.to(() => DetailScreenTwo(prodId: prodId));
        }
      },
      onError: (err) {
        debugPrint('====>>> error : $err');
      },
      onDone: () {
        _linkSubscription?.cancel();
      },
    );
  }

  Future<AppLinks> getAppLinks() async {
    return _appLinks;
  }
}

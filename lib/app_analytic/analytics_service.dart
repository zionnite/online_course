import 'dart:math';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'install_data.dart';

class AnalyticsService {
  final FirebaseAnalytics _firebaseAnalytics = FirebaseAnalytics.instance;
  // final FacebookAppEvents _facebookAppEvents = FacebookAppEvents();

  String? _currentUserId;
  String? _acquisitionSource;
  String? _acquisitionCampaign;
  String? _anonymousId;

  AnalyticsService() {
    _initializeAnonymousId();
  }

  // Future<void> init() async {
  //   await _facebookAppEvents.setAutoLogAppEventsEnabled(true);
  //   await _facebookAppEvents.setAdvertiserTracking(enabled: true);
  //   await _firebaseAnalytics.setAnalyticsCollectionEnabled(true);
  //
  //   // print('Firebase Analytics Enabled: ${await _firebaseAnalytics.isSupported()}');
  // }

  Future<void> init() async {
    // try {
    //   await _facebookAppEvents.setAutoLogAppEventsEnabled(true);
    //   await _facebookAppEvents.setAdvertiserTracking(enabled: true);
    // } catch (e) {
    //   print('Facebook App Events initialization error: $e');
    //   // Continue despite Facebook initialization failure
    // }

    try {
      await _firebaseAnalytics.setAnalyticsCollectionEnabled(true);
    } catch (e) {
      print('Firebase Analytics initialization error: $e');
    }
  }

  Future<void> _initializeAnonymousId() async {
    final _prefs = await SharedPreferences.getInstance();
    _anonymousId = _prefs.getString('anonymous_id') ?? _generateAnonymousId();
    await _prefs.setString('anonymous_id', _anonymousId!);
  }

  String _generateAnonymousId() {
    return 'anon_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(999999)}';
  }

  Future<void> identifyUser({
    required String userId,
    required String email,
    String? name,
  }) async {
    final previousAnonymousId = _anonymousId;
    _currentUserId = userId;

    final identifyParams = <String, Object>{
      'previous_anonymous_id': previousAnonymousId ?? 'unknown',
      'user_id': userId,
      'email': email,
    };
    if (name != null) {
      identifyParams['name'] = name;
    }

    await logEvent(name: 'user_identification', parameters: identifyParams);

    await _firebaseAnalytics.setUserId(id: userId);
    if (_acquisitionSource != null) {
      await _firebaseAnalytics.setUserProperty(
        name: 'acquisition_source',
        value: _acquisitionSource,
      );
    }
    if (_acquisitionCampaign != null) {
      await _firebaseAnalytics.setUserProperty(
        name: 'acquisition_campaign',
        value: _acquisitionCampaign,
      );
    }

    // await _facebookAppEvents.setUserData(
    //   email: email,
    //   firstName: name,
    // );

    _anonymousId = null;
  }

  // Future<void> logEvent({
  //   required String name,
  //   Map<String, Object>? parameters,
  // }) async {
  //   final enrichedParams = <String, Object>{
  //     ...?parameters,
  //     'identifier': _currentUserId ?? _anonymousId ?? 'unknown',
  //     'user_type': _currentUserId != null ? 'registered' : 'anonymous',
  //     'acquisition_source': _acquisitionSource ?? 'unknown',
  //     'acquisition_campaign': _acquisitionCampaign ?? 'unknown',
  //     'timestamp': DateTime.now().toIso8601String(),
  //   };
  //
  //   //print('Logging event: $name with params: $enrichedParams'); // Debug line
  //
  //   await _firebaseAnalytics.logEvent(
  //     name: name,
  //     parameters: enrichedParams,
  //   );
  //   await _facebookAppEvents.logEvent(
  //     name: name,
  //     parameters: enrichedParams.cast<String, dynamic>(),
  //   );
  // }
  //
  // Future<void> trackInstallSource(InstallData installData) async {
  //   _acquisitionSource = installData.source;
  //   _acquisitionCampaign = installData.campaign;
  //
  //   final installParams = <String, Object>{
  //     'install_source': installData.source,
  //     'campaign': installData.campaign,
  //     'install_time': DateTime.now().toIso8601String(),
  //   };
  //   if (installData.clickId != null) {
  //     installParams['click_id'] = installData.clickId!;
  //   }
  //
  //   await logEvent(name: 'app_install', parameters: installParams);
  //
  //   if (installData.source == 'facebook_ads') {
  //     await _facebookAppEvents.logEvent(
  //       name: 'fb_mobile_app_install',
  //       parameters: installParams.cast<String, dynamic>(),
  //     );
  //   }
  // }

  Future<void> logEvent({
    required String name,
    Map<String, Object>? parameters,
  }) async {
    final enrichedParams = <String, Object>{
      ...?parameters,
      'identifier': _currentUserId ?? _anonymousId ?? 'unknown',
      'user_type': _currentUserId != null ? 'registered' : 'anonymous',
      'acquisition_source': _acquisitionSource ?? 'unknown',
      'acquisition_campaign': _acquisitionCampaign ?? 'unknown',
      'timestamp': DateTime.now().toIso8601String(),
    };

    try {
      await _firebaseAnalytics.logEvent(
        name: name,
        parameters: enrichedParams,
      );
    } catch (e) {
      print('Firebase Analytics error: $e');
    }

    // try {
    //   await _facebookAppEvents.logEvent(
    //     name: name,
    //     parameters: enrichedParams.cast<String, dynamic>(),
    //   );
    // } catch (e) {
    //   print('Facebook App Events error: $e');
    //   // Continue app flow despite Facebook event logging failure
    // }
  }

  Future<void> trackInstallSource(InstallData installData) async {
    _acquisitionSource = installData.source;
    _acquisitionCampaign = installData.campaign;
    final installParams = <String, Object>{
      'install_source': installData.source,
      'campaign': installData.campaign,
      'install_time': DateTime.now().toIso8601String(),
    };
    if (installData.clickId != null) {
      installParams['click_id'] = installData.clickId!;
    }

    try {
      await logEvent(name: 'app_install', parameters: installParams);
    } catch (e) {
      print('Error logging app_install event: $e');
    }

    // if (installData.source == 'facebook_ads') {
    //   try {
    //     await _facebookAppEvents.logEvent(
    //       name: 'fb_mobile_app_install',
    //       parameters: installParams.cast<String, dynamic>(),
    //     );
    //   } catch (e) {
    //     print('Error logging fb_mobile_app_install event: $e');
    //   }
    // }
  }

  Future<void> logSignUp({
    required String method,
    Map<String, Object>? additionalParams,
  }) async {
    final params = <String, Object>{
      'method': method,
      ...?additionalParams,
    };
    await logEvent(name: 'sign_up', parameters: params);
  }

  Future<void> logLogin({
    required String method,
    Map<String, Object>? additionalParams,
  }) async {
    final params = <String, Object>{
      'method': method,
      ...?additionalParams,
    };
    await logEvent(name: 'login', parameters: params);
  }

  Future<void> logAddToCart({
    required String productId,
    required String productName,
    required double price,
    required int quantity,
    required String currency,
    Map<String, Object>? additionalParams,
  }) async {
    final params = <String, Object>{
      'product_id': productId,
      'product_name': productName,
      'price': price,
      'quantity': quantity,
      ...?additionalParams,
    };
    await logEvent(name: 'add_to_cart', parameters: params);
  }

  Future<void> logViewCart({
    required List<Map<String, Object>> items,
    required double totalValue,
    Map<String, Object>? additionalParams,
  }) async {
    final params = <String, Object>{
      'items': items,
      'total_value': totalValue,
      ...?additionalParams,
    };
    await logEvent(name: 'view_cart', parameters: params);
  }

  Future<void> logPurchase({
    required String userId,
    required double price,
    required String currency,
    required String paymentMethod,
    Map<String, Object>? additionalParams,
  }) async {
    final params = <String, Object>{
      'userId': userId,
      'price': price,
      'currency': currency,
      'paymentMethod': paymentMethod,
      ...?additionalParams,
    };
    await logEvent(name: 'purchase', parameters: params);
  }

  Future<void> logClearCart({
    required String userId,
    required String fullName,
  }) async {
    final params = <String, Object>{
      'userId': userId,
      'fullName': fullName,
    };
    await logEvent(name: 'clear_cart', parameters: params);
  }

  Future<void> logAddToWishlist({
    required String productId,
    required String productName,
    Map<String, Object>? additionalParams,
  }) async {
    final params = <String, Object>{
      'product_id': productId,
      'product_name': productName,
      ...?additionalParams,
    };
    await logEvent(name: 'add_to_wishlist', parameters: params);
  }

  Future<void> logRemoveFromWishlist({
    required String productId,
    required String productName,
    Map<String, Object>? additionalParams,
  }) async {
    final params = <String, Object>{
      'product_id': productId,
      'product_name': productName,
      ...?additionalParams,
    };
    await logEvent(name: 'remove_from_wishlist', parameters: params);
  }

  Future<void> logViewProduct({
    required String productId,
    required String productName,
    required double price,
    Map<String, Object>? additionalParams,
  }) async {
    final params = <String, Object>{
      'product_id': productId,
      'product_name': productName,
      'price': price,
      ...?additionalParams,
    };
    await logEvent(name: 'view_product', parameters: params);
  }

  Future<void> logSearch({
    required String searchTerm,
    Map<String, Object>? additionalParams,
  }) async {
    final params = <String, Object>{
      'search_term': searchTerm,
      ...?additionalParams,
    };
    await logEvent(name: 'search', parameters: params);
  }
}

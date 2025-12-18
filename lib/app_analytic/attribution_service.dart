import 'package:online_course/services/applinks_deeplink.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'analytics_service.dart';
import 'install_data.dart';

enum InstallSource { googleAds, facebookAds, organic }

class AttributionService {
  final AnalyticsService _analyticsService;
  final AppLinksDeepLink _appLinksDeepLink = AppLinksDeepLink.instance;

  static const String _firstLaunchKey = 'is_first_launch';
  static const String _installSourceKey = 'install_source';

  AttributionService(this._analyticsService);

  Future<InstallSource> getInstallSource() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? source = prefs.getString(_installSourceKey);

    switch (source) {
      case 'google_ads':
        return InstallSource.googleAds;
      case 'facebook_ads':
        return InstallSource.facebookAds;
      default:
        return InstallSource.organic;
    }
  }

  Future<void> checkInstallAttribution() async {
    final _appLinks = await _appLinksDeepLink.getAppLinks();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isFirstLaunch = prefs.getBool(_firstLaunchKey) ?? true;

    if (isFirstLaunch) {
      final Uri? initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        await _processInstallSource(initialLink, prefs);
      } else {
        await _markAsOrganic(prefs);
      }
      await prefs.setBool(_firstLaunchKey, false);
    }

    _appLinks.uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        _handleDeepLink(uri);
      }
    });
  }

  Future<void> _processInstallSource(Uri link, SharedPreferences prefs) async {
    if (link.host != 'app.zeefashion.online') return;

    final installData = _createInstallData(link.queryParameters);
    await prefs.setString(_installSourceKey, installData.source);
    await _analyticsService.trackInstallSource(installData);
  }

  InstallData _createInstallData(Map<String, String> params) {
    final gclid = params['gclid'];
    final fbclid = params['fbclid'];
    final utmSource = params['utm_source'];
    final utmCampaign = params['utm_campaign'];

    if (gclid != null || utmSource == 'google_ads') {
      return InstallData(
        source: 'google_ads',
        campaign: utmCampaign ?? 'unknown',
        clickId: gclid,
      );
    } else if (fbclid != null || utmSource == 'facebook') {
      return InstallData(
        source: 'facebook_ads',
        campaign: utmCampaign ?? 'unknown',
        clickId: fbclid,
      );
    }

    return InstallData(source: 'organic', campaign: 'organic_install');
  }

  Future<void> _markAsOrganic(SharedPreferences prefs) async {
    final installData = InstallData(
      source: 'organic',
      campaign: 'organic_install',
    );
    await prefs.setString(_installSourceKey, 'organic');
    await _analyticsService.trackInstallSource(installData);
  }

  void _handleDeepLink(Uri link) async {
    final prefs = await SharedPreferences.getInstance();
    await _processInstallSource(link, prefs);
  }
}

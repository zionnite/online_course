class InstallData {
  final String source;
  final String campaign;
  final String? clickId;

  InstallData({
    required this.source,
    required this.campaign,
    this.clickId,
  });

  Map<String, Object> toMap() {
    return {
      'source': source,
      'campaign': campaign,
      'install_time': DateTime.now().toIso8601String(),
      if (clickId != null) 'click_id': clickId!,
    };
  }
}

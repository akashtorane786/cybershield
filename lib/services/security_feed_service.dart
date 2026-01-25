class SecurityFeedService {
  Future<List<String>> fetchSecurityAlerts() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      '🔐 New Android malware detected in the wild',
      '⚠️ Phishing attacks increased by 30% this week',
      '🛡️ Security patch available for major devices',
    ];
  }
}

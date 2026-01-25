class IpService {
  Future<Map<String, String>> fetchIpInfo() async {
    await Future.delayed(const Duration(seconds: 1));

    return {
      'IP Address': '192.168.1.1',
      'Network': 'WiFi',
      'Location': 'India',
    };
  }
}

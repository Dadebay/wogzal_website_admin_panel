class ApiConstants {
  static const String serverBaseUrl = String.fromEnvironment(
    'SERVER_BASE_URL',
    defaultValue: 'http://216.250.11.77:5000',
  );
  static const String proxyApiBaseUrl = '$serverBaseUrl/proxy/api/';
}

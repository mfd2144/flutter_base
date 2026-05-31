class ApiConfig {
  const ApiConfig({
    required this.baseUrl,
    this.connectTimeoutMs = 30000,
    this.receiveTimeoutMs = 30000,
    this.sendTimeoutMs = 30000,
  });

  final String baseUrl;
  final int connectTimeoutMs;
  final int receiveTimeoutMs;
  final int sendTimeoutMs;
}

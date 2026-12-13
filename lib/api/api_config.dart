/// Alamat backend API (notification_api).
///
/// - Ngrok            : https://<domain-ngrok>.ngrok-free.app/api
/// - Emulator Android : http://10.0.2.2:5000/api
/// - HP fisik (WiFi)  : http://IP-LAPTOP:5000/api
///
/// Bisa juga diganti lewat terminal tanpa ubah kode:
///   flutter run --dart-define=API_BASE_URL=https://xxxx.ngrok-free.app/api
class ApiConfig {
  ApiConfig._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://liberty-voltage-hefty.ngrok-free.dev/api',
  );

  /// Batas waktu menunggu respons server.
  static const Duration timeout = Duration(seconds: 15);
}

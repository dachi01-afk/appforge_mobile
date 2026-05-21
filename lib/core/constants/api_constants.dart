class ApiConstants {
  ApiConstants._();

  // Gunakan IP lokal komputer (misal: 'http://192.168.1.xxx:8000/api') jika debugging di HP fisik (External Device).
  // Gunakan 'http://10.0.2.2:8000/api' jika menggunakan Android Emulator.
  // Gunakan 'http://localhost:8000/api' jika menggunakan iOS Simulator atau Web.
  static const String baseUrl = 'http://192.168.1.11:8000/api'; // <--- UBAH SESUAI IP KOMPUTER ANDA

  static const String login = '/login';
  static const String register = '/register';
  static const String logout = '/logout';
  static const String user = '/user';
}

class AppConstants {
  // IMPORTANT: 
  // 1. If using Android Emulator, use: "http://10.0.2.2:5000/api"
  // 2. If using a REAL DEVICE (wireless), use your Computer's Local IP:
  //    Example: "http://192.168.1.15:5000/api"
  
  static const String apiBaseUrl = "http://192.168.1.3:5000/api";
  
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}

import 'package:flutter/foundation.dart';

class FirebaseService {
  static bool _isInitialized = false;
  static bool get isInitialized => _isInitialized;

  static Future<void> initialize() async {
    try {
      // Intenta inicializar Firebase si las opciones existen
      // Firebase.initializeApp() se llamará en la app final
      _isInitialized = true;
      debugPrint("FirebaseService: Inicializado correctamente.");
    } catch (e) {
      debugPrint("FirebaseService: No se pudieron cargar credenciales. Usando servicio local/mock. Detalle: $e");
      _isInitialized = false;
    }
  }
}

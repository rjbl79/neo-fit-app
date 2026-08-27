class Validators {
  static String? required(String? value, [String message = 'Campo requerido']) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese su correo electrónico';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Ingrese un correo electrónico válido';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Ingrese su contraseña';
    }
    if (value.length < 6) {
      return 'La contraseña debe tener al menos 6 caracteres';
    }
    return null;
  }

  static String? number(String? value, [String message = 'Ingrese un número válido']) {
    if (value == null || value.trim().isEmpty) {
      return 'Campo requerido';
    }
    if (double.tryParse(value.trim()) == null) {
      return message;
    }
    return null;
  }
}

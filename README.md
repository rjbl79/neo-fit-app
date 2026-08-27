# NEOFIT - App de Gestión de Gimnasio Multiplataforma

![NEOFIT Banner](https://img.shields.io/badge/Flutter-Multiplatform-02569B?logo=flutter)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore%20%7C%20Storage%20%7C%20Messaging-FFCA28?logo=firebase)
![Riverpod](https://img.shields.io/badge/State_Management-Riverpod-00599C)
![FL Chart](https://img.shields.io/badge/Charts-fl__chart-00E676)

**NEOFIT** es una aplicación multiplataforma moderna, vibrante e intuitiva para la gestión integral de gimnasios y seguimiento fitness. Está diseñada tanto para **Usuarios (Alumnos)** que buscan registrar sus entrenamientos y medir su evolución corporal, como para **Entrenadores** que supervisan el progreso, asignan rutinas y motivan a sus alumnos.

---

## 🌟 Características Principales

### 1. 👤 Perfil Usuario (Alumno)
- **Perfil Personal**: Gestión de datos personales (Nombre, Apellido, Fecha de nacimiento, Estatura, Peso actual e historial, Sexo, Email, Teléfono, Foto de perfil).
- **Medidas Corporales**: Registro y seguimiento temporal de cintura, caderas, brazos, pecho, muslos, etc.
- **Rutinas & Ejercicios**: Crear, editar y eliminar rutinas personalizadas. Ejercicios con series, repeticiones, cargas (kg/lbs), descanso y notas técnicas.
- **Registro de Cargas**: Control detallado de peso levantado por ejercicio en cada sesión.
- **Clases**: Inscripción y registro de asistencia a clases (CrossFit, Spinning, Pilates, etc.).
- **Gráficos de Progreso (`fl_chart`)**:
  - Evolución de Peso Corporal
  - Evolución de Medidas Corporales
  - Progresión de Cargas por Ejercicio y Rutina
- **Notificaciones Motivacionales**: Sección con mensajes y avisos push inspiradores enviadas por entrenadores.

### 2. 🏋️ Perfil Entrenador
- **Alta & Gestión de Alumnos**: Registrar nuevos alumnos cargando su ficha técnica completa.
- **Asignación de Rutinas**: Crear, modificar y eliminar rutinas y clases directamente en la cuenta del alumno.
- **Monitoreo Individual**: Ver el listado de todos los alumnos asignados con acceso rápido a sus gráficos de progreso y rendimiento.
- **Mensajería Motivacional**: Enviar mensajes masivos o personalizados con notificaciones push.

---

## 🎨 Diseño Visual & Experiencia de Usuario
- **Tema Oscuro Cyber Fitness**: Fondo en tonos de carbón profundo (`#0F111A`), con acentos en **Verde Lima / Esmeralda (`#00E676`)** y **Naranja Neón (`#FF6D00`)**.
- **Glassmorphism**: Tarjetas translúcidas con bordes suaves y contraste optimizado.
- **Responsive Layout**: Adaptable a dispositivos móviles (iOS/Android) y escritorios (Windows/macOS/Linux/Web).

---

## 🏗️ Arquitectura del Proyecto (Clean Architecture - Feature First)

```
lib/
├── app/                  # Configuración global, temas y enrutamiento
│   ├── theme/            # Paleta de colores, tipografía y tema oscuro
│   └── router/           # Gestión de navegación con Riverpod
├── core/                 # Componentes y utilidades compartidas
│   ├── widgets/          # Custom Buttons, Glass Cards, Metric Cards, Charts Wrapper
│   └── services/         # Firebase y Servicio de Notificaciones
└── features/             # Módulos divididos por funcionalidad
    ├── auth/             # Login, Registro y Roles (Alumno vs Entrenador)
    ├── profile/          # Ficha personal y medidas corporales
    ├── routines/         # Rutinas, Ejercicios y Clases asistidas
    ├── progress/         # Gráficos con fl_chart y logs de carga
    ├── trainer/          # Panel de Entrenador y gestión de alumnos
    └── notifications/    # Sección y envío de mensajes motivacionales
```

---

## 🚀 Requisitos e Instalación

### Requisitos Previos
1. **Flutter SDK**: `>= 3.0.0`
2. **Dart SDK**: `>= 3.0.0`
3. **Firebase CLI** (opcional para vincular proyecto Firebase existente)

### Pasos para Ejecutar

1. **Clonar el repositorio**:
   ```bash
   git clone https://github.com/tu-usuario/NEOFIT.git
   cd NEOFIT
   ```

2. **Instalar dependencias**:
   ```bash
   flutter pub get
   ```

3. **Ejecutar en modo Desarrollo**:
   - **Escritorio (Windows / macOS / Linux)**:
     ```bash
     flutter run -d windows
     # o
     flutter run -d macos
     # o
     flutter run -d linux
     ```
   - **Móvil (Android / iOS)**:
     ```bash
     flutter run -d android
     # o
     flutter run -d ios
     ```
   - **Web**:
     ```bash
     flutter run -d chrome
     ```

---

## 🔥 Configuración de Firebase

El proyecto ya incluye la integración estructurada con los servicios de Firebase:
- `Firebase Auth` (Email/Contraseña)
- `Cloud Firestore` (Base de datos en tiempo real)
- `Firebase Storage` (Fotos de perfil y progreso)
- `Firebase Cloud Messaging` (Notificaciones Push)

### Vinculación de tu propio proyecto Firebase:
1. Ejecuta `flutterfire configure` con el Firebase CLI.
2. Reemplaza el archivo `lib/firebase_options.dart` generado automáticamente.
3. Despliega las reglas de seguridad:
   ```bash
   firebase deploy --only firestore:rules,storage
   ```

*(Nota: La aplicación incluye un servicio de Mock / Simulación automática en caso de ejecutarse en entornos donde Firebase no esté configurado explícitamente, permitiendo probar la interfaz y flujos sin interrupciones).*

---

## 📄 Licencia
Este proyecto fue creado como solución multiplataforma de gestión de gimnasio bajo licencia MIT.

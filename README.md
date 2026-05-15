# Sistema de Gestión de Alumnos

Aplicación móvil Flutter para la gestión de alumnos con autenticación básica y almacenamiento en memoria.

## Flujo de Navegación

```
Login → Menú Principal → Perfil
                       → Registrar Alumno
                       → Listar Alumnos
                       → Preguntas Frecuentes
                       → Cerrar Sesión (vuelve al Login)
```

## Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada
├── app.dart                  # Configuración de MaterialApp y tema
├── models/
│   ├── user.dart             # Modelo de usuario
│   └── student.dart          # Modelo de alumno
├── screens/
│   ├── login_screen.dart     # Pantalla de inicio de sesión
│   ├── home_screen.dart      # Menú principal con opciones
│   ├── profile_screen.dart   # Perfil del usuario autenticado
│   ├── register_student_screen.dart  # Formulario de registro
│   ├── list_students_screen.dart     # Listado de alumnos
│   └── faq_screen.dart       # Preguntas frecuentes
├── services/
│   ├── auth_service.dart     # Servicio de autenticación (ChangeNotifier)
│   └── student_service.dart  # CRUD de alumnos (singleton en memoria)
└── widgets/
    └── menu_tile.dart        # Componente reutilizable del menú
```

## Funcionalidades

- **Autenticación**: Login con validación básica (email y contraseña no vacíos).
- **Menú principal**: Acceso rápido a todas las secciones mediante tarjetas interactivas.
- **Perfil**: Visualización de los datos del usuario autenticado.
- **Registro de alumnos**: Formulario con validación para añadir nuevos alumnos.
- **Listado de alumnos**: Visualización y eliminación de alumnos registrados.
- **Preguntas frecuentes**: Sección informativa con expansión de respuestas.
- **Cierre de sesión**: Confirmación mediante diálogo antes de salir.

## Diseño

- Material 3 con `colorSchemeSeed`
- Gradientes en encabezados y botones
- Tarjetas con bordes redondeados (16px)
- Paleta de colores: índigo (#3F51B5) como color principal
- Tema claro con fondo #F5F5F5

## Tecnologías

- **Framework**: Flutter
- **Lenguaje**: Dart
- **Estado**: ChangeNotifier + ListenableBuilder
- **Persistencia**: En memoria (datos volátiles)

## Cómo ejecutar

```sh
flutter pub get
flutter run
```

trazapie/                                        → Carpeta raíz del proyecto Flutter
 ├── lib/                                        → Código principal de Flutter
 │    ├── main.dart                              → Punto de entrada de la app. Inicializa Firebase y ejecuta runApp().
 │    ├── app.dart                               → Define rutas, tema global y ProviderScope.
 │    ├── core/                                  → Carpeta de constantes y utilidades generales.
 │    │    ├── constants/                        → Valores constantes de la app.
 │    │    │     ├── colors.dart                 → Colores de la app.
 │    │    │     ├── styles.dart                 → Tipografía y estilos globales.
 │    │    │     ├── icons.dart                  → Iconos usados en la app.
 │    │    └── utils/                            → Funciones reutilizables.
 │    │          ├── formatters.dart             → Funciones para formatear datos (ej. pasos, calorías).
 │    │          ├── validators.dart             → Validaciones de formularios (email, números, etc.).
 │    │          ├── date_utils.dart             → Funciones para manejo de fechas.
 │    ├── data/                                  → Carpeta de datos y servicios.
 │    │    ├── models/                           → Clases que representan los datos.
 │    │    │     ├── user_model.dart             → Modelo de usuario.
 │    │    │     ├── recorrido_model.dart        → Modelo de recorrido (pasos, GPS, duración).
 │    │    │     ├── logro_model.dart            → Modelo de logros/insignias.
 │    │    └── services/                         → Servicios que interactúan con Firebase o sensores.
 │    │          ├── auth_service.dart           → Registro, login y logout de usuarios.
 │    │          ├── firestore_service.dart      → Lectura y escritura de datos en Firestore.
 │    │          ├── gps_service.dart            → Obtención de ubicación y pasos con GPS.
 │    ├── providers/                             → Gestión del estado de la app con Provider.
 │    │    ├── user_provider.dart                → Estado del usuario logueado.
 │    │    ├── pasos_provider.dart               → Estado del contador de pasos en tiempo real.
 │    │    ├── recorridos_provider.dart          → Estado de los recorridos y el historial.
 │    └── ui/                                    → Todo lo visual de la app.
 │         ├── screens/                          → Pantallas principales.
 │         │     ├── login_screen.dart           → Pantalla de login.
 │         │     ├── register_screen.dart        → Pantalla de registro.
 │         │     ├── dashboard_screen.dart       → Pantalla principal con contador de pasos.
 │         │     ├── historial_screen.dart       → Pantalla de historial de recorridos.
 │         │     ├── logros_screen.dart          → Pantalla de logros y retos.
 │         │     ├── perfil_screen.dart          → Pantalla de perfil y configuración de objetivos.
 │         └── widgets/                          → Componentes reutilizables.
 │               ├── step_counter_widget.dart    → Widget con contador de pasos.
 │               ├── logro_card.dart             → Tarjeta para mostrar un logro conseguido o bloqueado.
 │               ├── recorrido_card.dart         → Tarjeta para mostrar un recorrido.
 │               ├── custom_button.dart          → Botones personalizados.
 │               ├── input_field.dart            → Campos de texto e input reutilizables.
 ├── assets/                                     → Carpeta para recursos gráficos y fuentes.
 │    ├── images/                                → Imágenes de la app (logo, iconos, fondos).
 │    ├── icons/                                 → Iconos adicionales en formato SVG/PNG.
 │    └── fonts/                                 → Tipografías personalizadas.
 ├── pubspec.yaml                                → Archivo de configuración de Flutter y dependencias.
 ├── pubspec.lock                                → Generado automáticamente al instalar dependencias.
 ├── firebase_options.dart                       → Generado automáticamente por FlutterFire, contiene la configuración de Firebase.
 ├── android/                                    → Código nativo Android (generado por Flutter).
 ├── ios/                                        → Código nativo iOS (generado por Flutter).
 ├── web/                                        → Código web (generado por Flutter).
 ├── .gitignore                                  → Archivos que Git debe ignorar.
 └── test/                                       → Carpeta opcional para pruebas unitarias y de widgets.

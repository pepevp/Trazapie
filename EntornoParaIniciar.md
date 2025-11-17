Extensiones:

1. Flutter
2. Dart
3. Error Lens
4. Flutter Widget Snippets
5. Firebase Explorer (opcional pero útil) (Firestore Explorer la otra no sale)


Instalaciones necesarias:

preguntar a la ia paso a paso, porque es muy complicado

Primero android studio
    instalar dart y flutter en ese orden

despues flutter
    configurar algun que otro path

Al final desde powershell y teniendo iniciado android studio, debes ver el dispositivo android emulado, lo ejecutas y deberias verlo en el emulador de android, en la pantalla del telefono emulado (tarda en ejecutarse por lo menos la primera vez, esperar)

1. Flutter SDK  (https://docs.flutter.dev/get-started)

1️⃣ Descargar Flutter SDK

Ve a flutter.dev/docs/get-started/install

Descarga la versión estable para tu sistema operativo.

Extrae la carpeta en cualquier lugar que quieras (por ejemplo, D:\Herramientas\flutter).

No importa que sea otra unidad o carpeta, solo recuerda dónde la pusiste.

2️⃣ Configurar Flutter SDK en VS Code

Abre VS Code y abre tu carpeta existente trazapie con File → Open Folder.

Presiona Ctrl+Shift+P (o Cmd+Shift+P en Mac) para abrir la paleta de comandos.

Escribe:

Flutter: Change SDK


o si no aparece, usa:

Flutter: Select SDK

Si aun asi no aparece hay que añadir en los PATH de windows el de flutter la carpeta bin

VS Code te pedirá la ruta del SDK de Flutter.

Busca la carpeta donde extrajiste Flutter, por ejemplo:

D:\Herramientas\flutter


Selecciona la carpeta padre que contiene la carpeta bin.

3️⃣ Verificar que Flutter funciona

Abre la terminal integrada en VS Code.

Ejecuta:

flutter doctor


Esto revisa que Flutter, Dart, Android SDK y dispositivos estén listos.

Corrige cualquier advertencia que aparezca siguiendo las instrucciones de flutter doctor.






2. Android Studio SOLO para el emulador (no para escribir código)
3. Chrome (para pruebas Web, aunque no será prioridad)
4. Firebase CLI (para configurar el proyecto)
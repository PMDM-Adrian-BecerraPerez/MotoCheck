# MotoCheck - Adrián Becerra

Aplicación móvil minimalista desarrollada en **Flutter** para la asignatura de **Programación Multimedia y Dispositivos Móviles (PMDM)**, que combina contenido multimedia local (imagen, vídeo y audio) con animaciones nativas.

## Objetivo

Ofrecer una ficha interactiva y minimalista de motocicleta que permita consultar visualmente una revisión rápida en vídeo (junto con sus pares de apriete) y poner a prueba el oído mecánico mediante un minijuego de reconocimiento de motores por su sonido (1, 2, 3 o 4 cilindros).

## Descripción completa y detalles técnicos

La aplicación está construida íntegramente mediante composición de widgets nativos de Material 3 (sin librerías externas de interfaz) y gestiona todos sus recursos de forma local dentro del directorio `assets/`:

- **Pantalla principal (`lib/screens/home_screen.dart`):** Muestra una ficha resumen con `Card`, `Image.asset` y los botones de navegación hacia las dos secciones principales usando `Navigator.push`. La imagen incorpora una transición explícita **`Hero`** (`tag: 'moto-hero-image'`).
- **Revisión en vídeo (`lib/screens/video_screen.dart`):** Utiliza `VideoPlayerController.asset` para reproducir el clip local `assets/video/revision.mp4` ajustado a su relación de aspecto real (`AspectRatio`). Incluye controles de reproducción/pausa, reinicio y barra interactiva de progreso (`VideoProgressIndicator` con `allowScrubbing: true`). Los pares de apriete se despliegan y ocultan mediante la animación implícita **`AnimatedCrossFade`**.
- **Minijuego de audio (`lib/screens/sound_quiz_screen.dart`):** Carga un listado de pistas desde el modelo `lib/models/engine_sound.dart` y las reproduce con `AudioPlayer` (`AssetSource`). Incorpora dos animaciones implícitas sincronizadas con el estado:
  - **`AnimatedContainer`:** El botón circular de reproducción cambia suavemente de tamaño, color y sombra mientras suena el audio.
  - **`AnimatedSwitcher`:** Muestra con transición de fundido y escala el resultado (acierto/fallo), la explicación técnica del motor y el botón para avanzar.
- **Gestión de recursos:** Tanto `_controller.dispose()` (vídeo) como `_audioPlayer.dispose()` (audio) se ejecutan en el método `dispose()` de sus respectivos `StatefulWidget` para liberar memoria nativa al cerrar cada pantalla.

## Estructura del proyecto

```text
assets/
├── audio/
│   ├── motor_1cyl.mp3
│   ├── motor_2cyl.mp3
│   ├── motor_3cyl.mp3
│   └── motor_4cyl.mp3
├── images/
│   └── moto_hero.jpg
└── video/
    └── revision.mp4
lib/
├── models/
│   └── engine_sound.dart
├── screens/
│   ├── home_screen.dart
│   ├── sound_quiz_screen.dart
│   └── video_screen.dart
└── main.dart
```

## Paquetes / plugins utilizados

Se han incluido exclusivamente los dos plugins necesarios para las capacidades multimedia:

- **`video_player`**: Permite inicializar, reproducir, pausar, reiniciar y controlar el progreso temporal de archivos de vídeo locales (`.mp4`) de forma nativa en Android mediante ExoPlayer.
- **`audioplayers`**: Permite cargar y reproducir archivos de audio locales (`.mp3`) desde `assets/` con soporte para eventos de finalización (`onPlayerComplete`), control de pausa/parada y liberación de recursos.

## Vídeo demostrativo

- **Enlace al vídeo (YouTube - Oculto)**: [https://youtu.be/2W9x5BMJblE]


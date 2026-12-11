class EngineSound {
  final String title;
  final int cylinders;
  final String assetPath;
  final String technicalClue;
  final String exampleBike;

  const EngineSound({
    required this.title,
    required this.cylinders,
    required this.assetPath,
    required this.technicalClue,
    required this.exampleBike,
  });
}

const List<EngineSound> engineSoundsList = [
  EngineSound(
    title: 'Muestra #1',
    cylinders: 2,
    assetPath: 'audio/motor_2cyl.mp3',
    technicalClue:
    'Sonido grave y pulsante con calado irregular (tipo 270°/285°). Muy lleno en medios.',
    exampleBike: 'KTM 790 Duke (Bicilíndrico en paralelo)',
  ),
  EngineSound(
    title: 'Muestra #2',
    cylinders: 1,
    assetPath: 'audio/motor_1cyl.mp3',
    technicalClue:
    'Pistonadas muy marcadas y separadas entre sí a bajas vueltas, con golpe seco.',
    exampleBike: 'KTM 390 Duke / Enduro 4T (Monocilíndrico)',
  ),
  EngineSound(
    title: 'Muestra #3',
    cylinders: 3,
    assetPath: 'audio/motor_3cyl.mp3',
    technicalClue:
    'Mezcla entre el par grave de un bi y el aullido agudo de un tetra, con silbido característico.',
    exampleBike: 'Yamaha MT-09 / Triumph Street Triple (Tricilíndrico)',
  ),
  EngineSound(
    title: 'Muestra #4',
    cylinders: 4,
    assetPath: 'audio/motor_4cyl.mp3',
    technicalClue:
    'Sonido continuo, fino y muy agudo al subir de revoluciones. Encendido cada 180°.',
    exampleBike: 'Kawasaki ZX-6R / Yamaha R6 (Tetracilíndrico en línea)',
  ),
];
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/engine_sound.dart';

class SoundQuizScreen extends StatefulWidget {
  const SoundQuizScreen({super.key});

  @override
  State<SoundQuizScreen> createState() => _SoundQuizScreenState();
}

class _SoundQuizScreenState extends State<SoundQuizScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  int _currentIndex = 0;
  int _score = 0;
  bool _isPlaying = false;
  int? _selectedCylinders;

  EngineSound get _currentSound => engineSoundsList[_currentIndex];

  @override
  void initState() {
    super.initState();
    _audioPlayer.onPlayerComplete.listen((_) {
      if (mounted) {
        setState(() {
          _isPlaying = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _toggleAudio() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
      setState(() => _isPlaying = false);
    } else {
      await _audioPlayer.play(AssetSource(_currentSound.assetPath));
      setState(() => _isPlaying = true);
    }
  }

  Future<void> _selectAnswer(int cylinders) async {
    if (_selectedCylinders != null) return;

    await _audioPlayer.stop();
    setState(() {
      _isPlaying = false;
      _selectedCylinders = cylinders;
      if (cylinders == _currentSound.cylinders) {
        _score++;
      }
    });
  }

  Future<void> _nextQuestion() async {
    await _audioPlayer.stop();
    setState(() {
      _isPlaying = false;
      _selectedCylinders = null;
      _currentIndex = (_currentIndex + 1) % engineSoundsList.length;
    });
  }

  Future<void> _resetQuiz() async {
    await _audioPlayer.stop();
    setState(() {
      _isPlaying = false;
      _selectedCylinders = null;
      _currentIndex = 0;
      _score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bool hasAnswered = _selectedCylinders != null;
    final bool isCorrect = _selectedCylinders == _currentSound.cylinders;
    final bool isLast = _currentIndex == engineSoundsList.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Adivina el Motor'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                'Puntos: $_score/${engineSoundsList.length}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Indicador de pregunta actual
              Text(
                '${_currentSound.title} de ${engineSoundsList.length}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),

              // Botón central animado (AnimatedContainer)
              Center(
                child: GestureDetector(
                  onTap: _toggleAudio,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    width: _isPlaying ? 156 : 136,
                    height: _isPlaying ? 156 : 136,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _isPlaying
                          ? colorScheme.primary
                          : colorScheme.surfaceContainerHighest,
                      boxShadow: _isPlaying
                          ? [
                        BoxShadow(
                          color: colorScheme.primary.withValues(alpha: 0.45),
                          blurRadius: 24,
                          spreadRadius: 6,
                        ),
                      ]
                          : [],
                    ),
                    child: Icon(
                      _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      size: 68,
                      color: _isPlaying
                          ? colorScheme.onPrimary
                          : colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _isPlaying
                    ? 'Escuchando motor... pulsa para pausar'
                    : 'Pulsa para escuchar el sonido',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 28),

              // Opciones de respuesta (1, 2, 3 o 4 cilindros)
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 2.3,
                children: [1, 2, 3, 4].map((cyl) {
                  final bool isThisSelected = _selectedCylinders == cyl;
                  final bool isThisCorrect = cyl == _currentSound.cylinders;

                  Color? bgColor;
                  if (hasAnswered) {
                    if (isThisCorrect) {
                      bgColor = Colors.green.shade700;
                    } else if (isThisSelected) {
                      bgColor = Colors.red.shade700;
                    }
                  }

                  return ElevatedButton(
                    onPressed: hasAnswered ? null : () => _selectAnswer(cyl),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: bgColor,
                      disabledBackgroundColor: bgColor,
                      disabledForegroundColor: Colors.white,
                    ),
                    child: Text(
                      cyl == 1 ? '1 Cilindro' : '$cyl Cilindros',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Resultado y explicación técnica con AnimatedSwitcher
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(scale: animation, child: child),
                ),
                child: hasAnswered
                    ? Card(
                  key: ValueKey('result-$_currentIndex'),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isCorrect
                                  ? Icons.check_circle
                                  : Icons.cancel,
                              color: isCorrect
                                  ? Colors.greenAccent
                                  : Colors.redAccent,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                isCorrect
                                    ? '¡Correcto! Era un ${_currentSound.cylinders} cilindros'
                                    : 'Fallaste. Era un ${_currentSound.cylinders} cilindros',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _currentSound.exampleBike,
                          style: TextStyle(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(_currentSound.technicalClue),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed:
                          isLast ? _resetQuiz : _nextQuestion,
                          icon: Icon(
                            isLast ? Icons.refresh : Icons.arrow_forward,
                          ),
                          label: Text(
                            isLast ? 'Reiniciar Test' : 'Siguiente Audio',
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                    : const SizedBox.shrink(key: ValueKey('empty')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
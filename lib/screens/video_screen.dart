import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController _controller;
  bool _showSpecs = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/video/revision.mp4')
      ..initialize().then((_) {
        if (mounted) {
          setState(() {});
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
      } else {
        _controller.play();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Revisión Técnica'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Destino de la animación Hero desde HomeScreen
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Hero(
                    tag: 'moto-hero-image',
                    child: Image.asset(
                      'assets/images/moto_hero.jpg',
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Inspección Visual',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Control de tensión de cadena y estado general',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Reproductor de vídeo con VideoPlayer y VideoProgressIndicator
            Card(
              clipBehavior: Clip.antiAlias,
              child: _controller.value.isInitialized
                  ? Column(
                children: [
                  AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
                  VideoProgressIndicator(
                    _controller,
                    allowScrubbing: true,
                    colors: VideoProgressColors(
                      playedColor: colorScheme.primary,
                      bufferedColor: colorScheme.surfaceContainerHighest,
                      backgroundColor: Colors.black26,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 4.0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: _togglePlayPause,
                          icon: Icon(
                            _controller.value.isPlaying
                                ? Icons.pause_circle_filled
                                : Icons.play_circle_fill,
                            size: 36,
                            color: colorScheme.primary,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            _controller.seekTo(Duration.zero);
                            _controller.play();
                            setState(() {});
                          },
                          icon: const Icon(Icons.replay),
                          tooltip: 'Reiniciar vídeo',
                        ),
                      ],
                    ),
                  ),
                ],
              )
                  : const SizedBox(
                height: 220,
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Botón y tarjeta con animación implícita AnimatedCrossFade
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _showSpecs = !_showSpecs;
                });
              },
              icon: Icon(_showSpecs ? Icons.expand_less : Icons.expand_more),
              label: Text(
                _showSpecs
                    ? 'Ocultar Pares de Apriete'
                    : 'Ver Pares de Apriete (KTM 790)',
              ),
            ),
            const SizedBox(height: 12),
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 300),
              crossFadeState: _showSpecs
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: const SizedBox.shrink(),
              secondChild: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _specRow('Eje rueda trasera', '90 Nm'),
                      const Divider(),
                      _specRow('Holgura de cadena', '40 - 45 mm'),
                      const Divider(),
                      _specRow('Presión neumáticos (F/R)', '2.4 / 2.6 bar'),
                      const Divider(),
                      _specRow('Aceite recomendado', 'SAE 10W-50'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _specRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
}
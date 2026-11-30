import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import 'package:exemplo1/core/data/exercise_videos.dart';
import 'package:exemplo1/core/data/workouts.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';

/// Abre uma folha com o vídeo explicando como fazer o [exercise].
Future<void> showExerciseVideo(
  BuildContext context, {
  required Exercise exercise,
  required Color panelColor,
  required Color accent,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    constraints: const BoxConstraints(maxWidth: 480),
    builder: (_) => _ExerciseVideoSheet(
      exercise: exercise,
      color: panelColor.withAlpha(255),
      accent: accent,
    ),
  );
}

class _ExerciseVideoSheet extends StatefulWidget {
  final Exercise exercise;
  final Color color;
  final Color accent;

  const _ExerciseVideoSheet({
    required this.exercise,
    required this.color,
    required this.accent,
  });

  @override
  State<_ExerciseVideoSheet> createState() => _ExerciseVideoSheetState();
}

class _ExerciseVideoSheetState extends State<_ExerciseVideoSheet> {
  YoutubePlayerController? _controller;
  late final ExerciseVideo _video;

  @override
  void initState() {
    super.initState();
    _video = exerciseVideoFor(widget.exercise.name);
    final id = _video.youtubeId;
    if (id != null) {
      _controller = YoutubePlayerController.fromVideoId(
        videoId: id,
        autoPlay: false,
        params: const YoutubePlayerParams(
          showControls: true,
          showFullscreenButton: true,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller?.close();
    super.dispose();
  }

  Future<void> _open(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível abrir o YouTube.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.of(context).size.height * 0.92;
    final searchUrl = youtubeSearchUrl(
        'como fazer ${widget.exercise.name} execução correta');
    final id = _video.youtubeId;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Container(
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white38,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(widget.exercise.name, style: hfaText(20)),
                const SizedBox(height: 2),
                Text(widget.exercise.detail,
                    style: hfaText(14, color: widget.accent)),
                const SizedBox(height: 14),
                if (_controller != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: YoutubePlayer(
                      controller: _controller!,
                      aspectRatio: 16 / 9,
                    ),
                  )
                else
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.ondemand_video,
                              size: 40, color: widget.accent),
                          const SizedBox(height: 8),
                          Text(
                            'Toque em "Buscar vídeos no YouTube" para ver '
                            'como este exercício é feito.',
                            textAlign: TextAlign.center,
                            style: hfaText(13,
                                weight: FontWeight.w500,
                                color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (_video.note != null) ...[
                  const SizedBox(height: 10),
                  Text(_video.note!,
                      style: hfaText(12,
                          weight: FontWeight.w500, color: Colors.white70)),
                ],
                if (_video.howTo != null) ...[
                  const SizedBox(height: 14),
                  Text('Como fazer', style: hfaText(15)),
                  const SizedBox(height: 4),
                  Text(_video.howTo!,
                      style: hfaText(14,
                          weight: FontWeight.w500, color: Colors.white)),
                ],
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    if (id != null)
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white54)),
                        onPressed: () => _open(youtubeWatchUrl(id)),
                        icon: const Icon(Icons.open_in_new,
                            color: Colors.white, size: 18),
                        label: Text('Abrir no YouTube', style: hfaText(13)),
                      ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white54)),
                      onPressed: () => _open(searchUrl),
                      icon: const Icon(Icons.search,
                          color: Colors.white, size: 18),
                      label: Text(
                          id != null
                              ? 'Ver mais vídeos'
                              : 'Buscar vídeos no YouTube',
                          style: hfaText(13)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

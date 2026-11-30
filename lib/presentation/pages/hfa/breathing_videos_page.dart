import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import 'package:exemplo1/core/data/breathing_videos.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/content_panel.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';

/// Meditação/Respiração: vídeo + explicação embaixo.
class BreathingVideosPage extends StatefulWidget {
  const BreathingVideosPage({super.key});

  @override
  State<BreathingVideosPage> createState() => _BreathingVideosPageState();
}

class _BreathingVideosPageState extends State<BreathingVideosPage> {
  late final YoutubePlayerController _controller;
  late final YoutubePlayerController _musicController;
  int _index = 0;
  int _musicIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController.fromVideoId(
      videoId: breathingVideos.first.youtubeId,
      autoPlay: false,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
      ),
    );
    _musicController = YoutubePlayerController.fromVideoId(
      videoId: relaxingMusic.first.youtubeId,
      autoPlay: false,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: false,
      ),
    );
  }

  void _selectMusic(int i) {
    if (i == _musicIndex) return;
    setState(() => _musicIndex = i);
    _musicController.loadVideoById(videoId: relaxingMusic[i].youtubeId);
  }

  void _select(int i) {
    if (i == _index) return;
    setState(() => _index = i);
    _controller.loadVideoById(videoId: breathingVideos[i].youtubeId);
  }

  @override
  void dispose() {
    _controller.close();
    _musicController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final video = breathingVideos[_index];
    return HfaScaffold(
      background: 'assets/bg/page3.jpg',
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 56, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageTitle('Meditação/Respiração',
                  subtitle: 'Aprenda a respirar e a meditar com vídeos guiados'),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  aspectRatio: 16 / 9,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: breathingVideos.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    final selected = i == _index;
                    return ChoiceChip(
                      label: Text(
                        'Vídeo ${i + 1} · ${breathingVideos[i].duration}',
                        style: hfaText(13,
                            color: selected ? Colors.white : Colors.white70),
                      ),
                      selected: selected,
                      selectedColor: HfaColors.night,
                      backgroundColor: const Color(0x66000000),
                      side: BorderSide.none,
                      onSelected: (_) => _select(i),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              ContentPanel(
                color: const Color(0xCC141446),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(video.title, style: hfaText(18)),
                    const SizedBox(height: 8),
                    Text(
                      video.description,
                      style: hfaText(14,
                          weight: FontWeight.w500, color: Colors.white),
                    ),
                    const SizedBox(height: 14),
                    Text('Passo a passo', style: hfaText(15)),
                    const SizedBox(height: 6),
                    for (var n = 0; n < video.steps.length; n++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${n + 1}. ',
                                style: hfaText(14, color: HfaColors.night)),
                            Expanded(
                              child: Text(
                                video.steps[n],
                                style: hfaText(14,
                                    weight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 8),
                    Text(
                      'Se sentir tontura, volte a respirar normalmente. '
                      'Estas práticas não substituem acompanhamento médico ou psicológico.',
                      style: hfaText(12,
                          weight: FontWeight.w500, color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ContentPanel(
                color: const Color(0xCC141446),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.music_note, color: Colors.white),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text('Música relaxante', style: hfaText(18)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Aperte play e faça a respiração ouvindo a música. '
                      'Se estiver com um vídeo tocando, pause-o antes.',
                      style: hfaText(13,
                          weight: FontWeight.w500, color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: YoutubePlayer(
                        controller: _musicController,
                        aspectRatio: 16 / 9,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (var i = 0; i < relaxingMusic.length; i++)
                          ChoiceChip(
                            label: Text(
                              'Música ${i + 1} · ${relaxingMusic[i].duration}',
                              style: hfaText(12,
                                  color: i == _musicIndex
                                      ? Colors.white
                                      : Colors.white70),
                            ),
                            selected: i == _musicIndex,
                            selectedColor: HfaColors.night,
                            backgroundColor: const Color(0x66000000),
                            side: BorderSide.none,
                            showCheckmark: false,
                            onSelected: (_) => _selectMusic(i),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(relaxingMusic[_musicIndex].title, style: hfaText(15)),
                    const SizedBox(height: 4),
                    Text(
                      relaxingMusic[_musicIndex].description,
                      style: hfaText(13,
                          weight: FontWeight.w500, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'A música toca enquanto o app estiver aberto na tela.',
                      style: hfaText(11,
                          weight: FontWeight.w500, color: Colors.white54),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';

/// Cronômetro e Timer (ícone do canto inferior esquerdo do menu).
class StopwatchPage extends StatefulWidget {
  const StopwatchPage({super.key});

  @override
  State<StopwatchPage> createState() => _StopwatchPageState();
}

class _StopwatchPageState extends State<StopwatchPage> {
  final Stopwatch _sw = Stopwatch();
  Timer? _timer;
  int _mode = 0; // 0 = cronômetro, 1 = timer

  void _toggle() {
    if (_sw.isRunning) {
      _sw.stop();
      _timer?.cancel();
    } else {
      _sw.start();
      _timer = Timer.periodic(
        const Duration(milliseconds: 50),
        (_) => setState(() {}),
      );
    }
    setState(() {});
  }

  void _reset() {
    _sw.reset();
    setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _format(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    final cs = (d.inMilliseconds.remainder(1000) ~/ 10);
    return '${two(d.inMinutes)}:${two(d.inSeconds.remainder(60))}.${two(cs)}';
  }

  Widget _buildStopwatch() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_format(_sw.elapsed), style: hfaText(48)),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: HfaColors.sky,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14)),
              onPressed: _toggle,
              child:
                  Text(_sw.isRunning ? 'Pausar' : 'Iniciar', style: hfaText(16)),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white54),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14)),
              onPressed: _reset,
              child: Text('Zerar', style: hfaText(16)),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: 'assets/bg/page2.jpg',
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 72),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xB3000000),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<int>(
                  style: SegmentedButton.styleFrom(
                    foregroundColor: Colors.white,
                    selectedForegroundColor: Colors.white,
                    selectedBackgroundColor: HfaColors.sky,
                    side: const BorderSide(color: Colors.white54),
                  ),
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                      value: 0,
                      icon: const Icon(Icons.timer_outlined),
                      label: Text('Cronômetro', style: hfaText(14)),
                    ),
                    ButtonSegment(
                      value: 1,
                      icon: const Icon(Icons.hourglass_bottom),
                      label: Text('Timer', style: hfaText(14)),
                    ),
                  ],
                  selected: {_mode},
                  onSelectionChanged: (s) => setState(() => _mode = s.first),
                ),
                const SizedBox(height: 20),
                if (_mode == 0) _buildStopwatch() else const _TimerPanel(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Timer (contagem regressiva) com valores rápidos.
class _TimerPanel extends StatefulWidget {
  const _TimerPanel();

  @override
  State<_TimerPanel> createState() => _TimerPanelState();
}

class _TimerPanelState extends State<_TimerPanel> {
  int _minutes = 1;
  int _seconds = 0;
  Duration _total = Duration.zero;
  Duration _remaining = Duration.zero;
  DateTime? _endAt;
  Timer? _ticker;
  bool _running = false;
  bool _started = false;
  AudioPlayer? _player;

  @override
  void dispose() {
    _ticker?.cancel();
    _player?.stop();
    _player?.dispose();
    super.dispose();
  }

  /// Toca o alarme em repetição até o usuário fechar o aviso.
  Future<void> _startAlarm() async {
    try {
      _player ??= AudioPlayer();
      await _player!.setReleaseMode(ReleaseMode.loop);
      await _player!.play(AssetSource('sounds/alarm.wav'));
    } catch (_) {
      // Se o áudio falhar, ainda há vibração e o aviso na tela.
      SystemSound.play(SystemSoundType.alert);
    }
  }

  Future<void> _stopAlarm() async {
    try {
      await _player?.stop();
    } catch (_) {}
  }

  void _start() {
    if (!_started) {
      _total = Duration(minutes: _minutes, seconds: _seconds);
      if (_total == Duration.zero) return;
      _remaining = _total;
    }
    _endAt = DateTime.now().add(_remaining);
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(milliseconds: 200), (_) => _tick());
    setState(() {
      _running = true;
      _started = true;
    });
  }

  void _pause() {
    _ticker?.cancel();
    final left = _endAt!.difference(DateTime.now());
    setState(() {
      _running = false;
      _remaining = left.isNegative ? Duration.zero : left;
    });
  }

  void _reset() {
    _ticker?.cancel();
    setState(() {
      _running = false;
      _started = false;
      _remaining = Duration.zero;
    });
  }

  void _tick() {
    final left = _endAt!.difference(DateTime.now());
    if (left <= Duration.zero) {
      _finish();
    } else {
      setState(() => _remaining = left);
    }
  }

  Future<void> _finish() async {
    _ticker?.cancel();
    setState(() {
      _running = false;
      _started = false;
      _remaining = Duration.zero;
    });
    HapticFeedback.heavyImpact();
    _startAlarm();
    if (!mounted) {
      _stopAlarm();
      return;
    }
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text('Tempo esgotado!'),
        content: const Text('O timer chegou ao fim.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Parar alarme'),
          ),
        ],
      ),
    );
    await _stopAlarm();
  }

  void _preset(int minutes, int seconds) {
    setState(() {
      _minutes = minutes;
      _seconds = seconds;
    });
  }

  String _two(int n) => n.toString().padLeft(2, '0');

  Widget _stepper(String label, int value, VoidCallback minus,
      VoidCallback plus) {
    return Column(
      children: [
        Text(label, style: hfaText(13, color: Colors.white70)),
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: minus,
              icon: const Icon(Icons.remove_circle_outline,
                  color: Colors.white),
              tooltip: 'Diminuir',
            ),
            SizedBox(
              width: 56,
              child: Text(_two(value),
                  textAlign: TextAlign.center, style: hfaText(32)),
            ),
            IconButton(
              onPressed: plus,
              icon:
                  const Icon(Icons.add_circle_outline, color: Colors.white),
              tooltip: 'Aumentar',
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final secsLeft = (_remaining.inMilliseconds / 1000).ceil();
    final progress = _total.inMilliseconds == 0
        ? 0.0
        : _remaining.inMilliseconds / _total.inMilliseconds;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!_started) ...[
          _stepper(
            'Minutos',
            _minutes,
            () => setState(() => _minutes = (_minutes - 1).clamp(0, 99)),
            () => setState(() => _minutes = (_minutes + 1).clamp(0, 99)),
          ),
          _stepper(
            'Segundos',
            _seconds,
            () => setState(() => _seconds = (_seconds - 5).clamp(0, 59)),
            () => setState(() => _seconds = (_seconds + 5).clamp(0, 59)),
          ),
          const SizedBox(height: 8),
          Text('Tempos rápidos', style: hfaText(13, color: Colors.white70)),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final p in const [
                ['30 s', 0, 30],
                ['1 min', 1, 0],
                ['2 min', 2, 0],
                ['5 min', 5, 0],
                ['6 min', 6, 0],
                ['10 min', 10, 0],
              ])
                _PresetButton(
                  label: p[0] as String,
                  selected: _minutes == p[1] && _seconds == p[2],
                  onTap: () => _preset(p[1] as int, p[2] as int),
                ),
            ],
          ),
        ] else ...[
          Text('${_two(secsLeft ~/ 60)}:${_two(secsLeft % 60)}',
              style: hfaText(56)),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
            color: HfaColors.sky,
            backgroundColor: Colors.white24,
          ),
        ],
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: HfaColors.sky,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14)),
              onPressed: _running ? _pause : _start,
              child: Text(
                  _running ? 'Pausar' : (_started ? 'Continuar' : 'Iniciar'),
                  style: hfaText(16)),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white54),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14)),
              onPressed: _reset,
              child: Text('Zerar', style: hfaText(16)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Mantenha o app aberto: um alarme toca quando o tempo acabar.',
          style: hfaText(11, weight: FontWeight.w500, color: Colors.white54),
        ),
      ],
    );
  }
}

/// Botão de tempo rápido, com cores sólidas para ficar sempre legível.
class _PresetButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PresetButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? HfaColors.sky : const Color(0xFF1E4F8F),
      shape: StadiumBorder(
        side: BorderSide(
          color: selected ? Colors.white : Colors.white54,
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Text(
            label,
            style: hfaText(14,
                color: selected ? const Color(0xFF0B2A52) : Colors.white),
          ),
        ),
      ),
    );
  }
}

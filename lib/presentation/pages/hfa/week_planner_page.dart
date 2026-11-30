import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/content_panel.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';
import 'package:exemplo1/presentation/widgets/workout_calendar.dart';

const List<String> _weekDays = [
  'Segunda',
  'Terça',
  'Quarta',
  'Quinta',
  'Sexta',
  'Sábado',
  'Domingo',
];

/// Tabela com os dias da semana para a pessoa escrever o que vai fazer.
/// O texto é salvo automaticamente no aparelho.
class WeekPlannerPage extends StatefulWidget {
  final String background;
  final String title;
  final String subtitle;
  final String hint;
  final String storageKey;
  final Color panelColor;
  final Color accent;

  const WeekPlannerPage({
    super.key,
    required this.background,
    required this.title,
    required this.subtitle,
    required this.hint,
    required this.storageKey,
    required this.panelColor,
    required this.accent,
  });

  @override
  State<WeekPlannerPage> createState() => _WeekPlannerPageState();
}

class _WeekPlannerPageState extends State<WeekPlannerPage> {
  final List<TextEditingController> _controllers =
      List.generate(_weekDays.length, (_) => TextEditingController());
  bool _loaded = false;
  int _view = 0; // 0 = tabela da semana, 1 = calendário

  @override
  void initState() {
    super.initState();
    _load();
  }

  String _key(int i) => '${widget.storageKey}_$i';

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      for (var i = 0; i < _controllers.length; i++) {
        _controllers[i].text = prefs.getString(_key(i)) ?? '';
      }
    } catch (_) {
      // Sem armazenamento disponível: a tabela funciona, mas não persiste.
    }
    if (mounted) setState(() => _loaded = true);
  }

  Future<void> _save(int i) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key(i), _controllers[i].text);
    } catch (_) {}
  }

  Future<void> _clearAll() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Limpar tabela?'),
        content: const Text('Todos os dias serão apagados.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Limpar')),
        ],
      ),
    );
    if (ok != true) return;
    for (var i = 0; i < _controllers.length; i++) {
      _controllers[i].clear();
      await _save(i);
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: widget.background,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 56, 16, 24),
          children: [
            PageTitle(widget.title, subtitle: widget.subtitle),
            const SizedBox(height: 12),
            SegmentedButton<int>(
              style: SegmentedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: const Color(0x66000000),
                selectedForegroundColor: Colors.black,
                selectedBackgroundColor: widget.accent,
                side: const BorderSide(color: Colors.white38),
              ),
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: 0,
                  icon: const Icon(Icons.table_rows_outlined),
                  label: Text('Semana', style: hfaText(13)),
                ),
                ButtonSegment(
                  value: 1,
                  icon: const Icon(Icons.calendar_month),
                  label: Text('Calendário', style: hfaText(13)),
                ),
              ],
              selected: {_view},
              onSelectionChanged: (s) => setState(() => _view = s.first),
            ),
            const SizedBox(height: 12),
            if (_view == 1 && _loaded)
              WorkoutCalendar(
                storageKey: widget.storageKey,
                weekTemplate: [for (final c in _controllers) c.text],
                hint: widget.hint,
                panelColor: widget.panelColor,
                accent: widget.accent,
              )
            else ...[
            ContentPanel(
              color: widget.panelColor,
              padding: const EdgeInsets.all(8),
              child: !_loaded
                  ? const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : Table(
                      columnWidths: const {
                        0: FixedColumnWidth(88),
                        1: FlexColumnWidth(),
                      },
                      defaultVerticalAlignment:
                          TableCellVerticalAlignment.middle,
                      border: TableBorder.symmetric(
                        inside: const BorderSide(color: Colors.white24),
                      ),
                      children: [
                        TableRow(children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text('Dia',
                                style: hfaText(14, color: widget.accent)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text('Exercícios',
                                style: hfaText(14, color: widget.accent)),
                          ),
                        ]),
                        for (var i = 0; i < _weekDays.length; i++)
                          TableRow(children: [
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(_weekDays[i], style: hfaText(14)),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 4),
                              child: TextField(
                                controller: _controllers[i],
                                minLines: 2,
                                maxLines: null,
                                keyboardType: TextInputType.multiline,
                                textCapitalization:
                                    TextCapitalization.sentences,
                                style: hfaText(14,
                                    weight: FontWeight.w500,
                                    color: Colors.white),
                                cursorColor: widget.accent,
                                decoration: InputDecoration(
                                  hintText: widget.hint,
                                  hintStyle: hfaText(12,
                                      weight: FontWeight.w400,
                                      color: Colors.white38),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                                onChanged: (_) => _save(i),
                              ),
                            ),
                          ]),
                      ],
                    ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: _loaded ? _clearAll : null,
                icon: const Icon(Icons.delete_outline, color: Colors.white),
                label: Text('Limpar tabela', style: hfaText(14)),
              ),
            ),
            ],
          ],
        ),
      ),
    );
  }
}

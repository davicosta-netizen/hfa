import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'content_panel.dart';

const List<String> _monthNames = [
  'Janeiro',
  'Fevereiro',
  'Março',
  'Abril',
  'Maio',
  'Junho',
  'Julho',
  'Agosto',
  'Setembro',
  'Outubro',
  'Novembro',
  'Dezembro',
];

const List<String> _weekdayNames = [
  'Segunda-feira',
  'Terça-feira',
  'Quarta-feira',
  'Quinta-feira',
  'Sexta-feira',
  'Sábado',
  'Domingo',
];

/// Calendário mensal ligado à tabela da semana.
///
/// - O que está escrito na tabela para um dia da semana (ex.: Segunda) vale
///   para TODAS as segundas do calendário.
/// - Se a pessoa editar um dia específico, só aquele dia muda (exceção); as
///   outras segundas continuam com o texto da tabela.
/// - "Voltar ao padrão" remove a exceção daquele dia.
class WorkoutCalendar extends StatefulWidget {
  final String storageKey;
  final List<String> weekTemplate; // 7 textos: segunda ... domingo
  final String hint;
  final Color panelColor;
  final Color accent;

  const WorkoutCalendar({
    super.key,
    required this.storageKey,
    required this.weekTemplate,
    required this.hint,
    required this.panelColor,
    required this.accent,
  });

  @override
  State<WorkoutCalendar> createState() => _WorkoutCalendarState();
}

class _WorkoutCalendarState extends State<WorkoutCalendar> {
  late DateTime _month;
  late DateTime _selected;
  final TextEditingController _controller = TextEditingController();
  // Exceções: texto de um dia específico (sobrepõe o padrão da semana).
  Map<String, String> _notes = {};
  bool _loaded = false;

  String get _prefsKey => '${widget.storageKey}_calendar';

  /// Texto padrão da tabela para o dia da semana de [d].
  String _templateFor(DateTime d) {
    final i = d.weekday - 1; // segunda = 0 ... domingo = 6
    return i < widget.weekTemplate.length ? widget.weekTemplate[i] : '';
  }

  bool _isOverridden(DateTime d) => _notes.containsKey(_keyOf(d));

  /// Texto que vale para o dia: exceção, se houver, senão o padrão.
  String _effectiveFor(DateTime d) => _notes[_keyOf(d)] ?? _templateFor(d);

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selected = DateTime(now.year, now.month, now.day);
    _month = DateTime(now.year, now.month);
    _load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _keyOf(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefsKey);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        _notes = decoded.map((k, v) => MapEntry(k, v.toString()));
      }
    } catch (_) {
      // Sem armazenamento: o calendário funciona, mas não persiste.
    }
    _controller.text = _effectiveFor(_selected);
    if (mounted) setState(() => _loaded = true);
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, jsonEncode(_notes));
    } catch (_) {}
  }

  void _onChanged(String text) {
    final key = _keyOf(_selected);
    setState(() {
      if (text == _templateFor(_selected)) {
        _notes.remove(key); // igual ao padrão: não é exceção
      } else {
        _notes[key] = text; // inclui texto vazio (dia de descanso)
      }
    });
    _persist();
  }

  void _restoreDefault() {
    setState(() {
      _notes.remove(_keyOf(_selected));
      _controller.text = _templateFor(_selected);
    });
    _persist();
  }

  void _selectDay(DateTime day) {
    setState(() {
      _selected = day;
      _controller.text = _effectiveFor(day);
    });
  }

  void _changeMonth(int delta) {
    setState(() {
      _month = DateTime(_month.year, _month.month + delta);
    });
  }

  void _goToday() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    setState(() {
      _month = DateTime(now.year, now.month);
    });
    _selectDay(today);
  }

  Widget _dayCell(int day) {
    final date = DateTime(_month.year, _month.month, day);
    final now = DateTime.now();
    final isToday =
        date.year == now.year && date.month == now.month && date.day == now.day;
    final isSelected = _keyOf(date) == _keyOf(_selected);
    final hasNote = _effectiveFor(date).trim().isNotEmpty;
    final overridden = _isOverridden(date);

    return InkWell(
      customBorder: const CircleBorder(),
      onTap: () => _selectDay(date),
      child: Container(
        height: 46,
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? widget.accent : Colors.transparent,
          border: isToday && !isSelected
              ? Border.all(color: widget.accent, width: 1.5)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$day',
              style: hfaText(14,
                  color: isSelected ? Colors.black : Colors.white),
            ),
            const SizedBox(height: 2),
            // Círculo = treino do padrão da semana; losango = dia alterado.
            Transform.rotate(
              angle: overridden ? 0.785398 : 0,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: overridden ? BoxShape.rectangle : BoxShape.circle,
                  color: (hasNote || overridden)
                      ? (isSelected ? Colors.black : widget.accent)
                      : Colors.transparent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return ContentPanel(
        color: widget.panelColor,
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    final first = DateTime(_month.year, _month.month, 1);
    final lead = first.weekday % 7; // domingo = 0
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final rows = ((lead + daysInMonth) / 7).ceil();
    const weekLetters = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ContentPanel(
          color: widget.panelColor,
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => _changeMonth(-1),
                    icon: const Icon(Icons.chevron_left, color: Colors.white),
                    tooltip: 'Mês anterior',
                  ),
                  Expanded(
                    child: Text(
                      '${_monthNames[_month.month - 1]} ${_month.year}',
                      textAlign: TextAlign.center,
                      style: hfaText(17),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _changeMonth(1),
                    icon: const Icon(Icons.chevron_right, color: Colors.white),
                    tooltip: 'Próximo mês',
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: _goToday,
                  icon: Icon(Icons.today, color: widget.accent, size: 18),
                  label: Text('Hoje',
                      style: hfaText(13, color: widget.accent)),
                ),
              ),
              Table(
                children: [
                  TableRow(children: [
                    for (final l in weekLetters)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Center(
                          child: Text(l,
                              style: hfaText(13, color: widget.accent)),
                        ),
                      ),
                  ]),
                  for (var r = 0; r < rows; r++)
                    TableRow(children: [
                      for (var c = 0; c < 7; c++)
                        () {
                          final day = r * 7 + c - lead + 1;
                          if (day < 1 || day > daysInMonth) {
                            return const SizedBox(height: 50);
                          }
                          return _dayCell(day);
                        }(),
                    ]),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ContentPanel(
          color: widget.panelColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_weekdayNames[_selected.weekday - 1]}, '
                '${_selected.day} de ${_monthNames[_selected.month - 1].toLowerCase()}',
                style: hfaText(16, color: widget.accent),
              ),
              const SizedBox(height: 4),
              Text(
                _isOverridden(_selected)
                    ? 'Alterado só para este dia. As outras '
                        '${_weekdayNames[_selected.weekday - 1].toLowerCase()}s '
                        'seguem a tabela.'
                    : 'Segue a tabela: vale para todas as '
                        '${_weekdayNames[_selected.weekday - 1].toLowerCase()}s. '
                        'Edite para mudar só este dia.',
                style: hfaText(12,
                    weight: FontWeight.w500, color: Colors.white70),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _controller,
                minLines: 4,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                style: hfaText(14,
                    weight: FontWeight.w500, color: Colors.white),
                cursorColor: widget.accent,
                decoration: InputDecoration(
                  hintText: widget.hint,
                  hintStyle: hfaText(13,
                      weight: FontWeight.w400, color: Colors.white38),
                  filled: true,
                  fillColor: const Color(0x33FFFFFF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: _onChanged,
              ),
              if (_isOverridden(_selected))
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: _restoreDefault,
                    icon: Icon(Icons.restore, color: widget.accent, size: 18),
                    label: Text('Voltar ao padrão da semana',
                        style: hfaText(13, color: widget.accent)),
                  ),
                ),
              const SizedBox(height: 6),
              Text(
                '● dia com treino da tabela     ◆ dia alterado por você. '
                'O texto é salvo automaticamente.',
                style: hfaText(11,
                    weight: FontWeight.w500, color: Colors.white54),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

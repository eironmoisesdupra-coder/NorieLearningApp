import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/norie_theme.dart';
import '../../../core/progression/norie_progression.dart';
import '../../science/data/chemistry_catalog.dart';
import '../../../core/widgets/norie_ambient_backdrop.dart';
import '../../../core/widgets/norie_fun.dart';
import '../data/norie_exam_goal_store.dart';
import '../data/norie_study_reminders.dart';
import '../domain/norie_exam_goal.dart';

/// Set an exam date for a countdown and daily pace, and turn on a study
/// reminder.
class NorieExamGoalScreen extends StatefulWidget {
  const NorieExamGoalScreen({super.key, this.today});

  /// For tests; defaults to now.
  final DateTime? today;

  @override
  State<NorieExamGoalScreen> createState() => _NorieExamGoalScreenState();
}

class _NorieExamGoalScreenState extends State<NorieExamGoalScreen> {
  static final _prc = Uri.parse('https://www.prc.gov.ph');

  final _store = NorieExamGoalStore.instance;
  late NorieExamKind _kind;
  late final TextEditingController _name;
  DateTime? _date;
  bool _busy = false;

  DateTime get _today {
    final t = widget.today ?? DateTime.now();
    return DateTime(t.year, t.month, t.day);
  }

  @override
  void initState() {
    super.initState();
    final goal = _store.goal;
    _kind = goal?.kind ?? NorieExamKind.board;
    _name = TextEditingController(text: goal?.name ?? '');
    _date = goal?.date;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date != null && !_date!.isBefore(_today)
          ? _date!
          : _today.add(const Duration(days: 90)),
      firstDate: _today.add(const Duration(days: 1)),
      lastDate: _today.add(const Duration(days: 365 * 3)),
      helpText: 'Exam date',
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    final date = _date;
    if (date == null) return;
    final lessonIds = ScienceCatalog.places.keys
        .where((id) => !NorieProgression.instance.isTopicCompleted(id))
        .toList();
    await _store.setGoal(NorieExamGoal(
      kind: _kind,
      name: _name.text.trim(),
      date: date,
      setOn: _today,
      lessonsLeftWhenSet: lessonIds.length,
      lessonIds: lessonIds,
    ));
    if (mounted) Navigator.of(context).maybePop();
  }

  Future<void> _remove() async {
    await _store.clearGoal();
    if (mounted) Navigator.of(context).maybePop();
  }

  Future<void> _toggleReminder(bool on) async {
    final reminders = NorieStudyReminders.instance;
    if (!on) {
      await _store.setReminder(_store.reminder.copyWith(enabled: false));
      return;
    }
    setState(() => _busy = true);
    final allowed = await reminders.enable(_store.reminder);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!allowed) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
              'Notifications are off for Norie. Allow them in your phone’s settings to get reminders.')));
    }
  }

  Future<void> _pickTime() async {
    final r = _store.reminder;
    final picked = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: r.hour, minute: r.minute),
        helpText: 'Reminder time');
    if (picked == null) return;
    await _store
        .setReminder(r.copyWith(hour: picked.hour, minute: picked.minute));
  }

  @override
  Widget build(BuildContext context) {
    final date = _date;
    final hint = switch (_kind) {
      NorieExamKind.board => 'For example: LET, Chemist board',
      NorieExamKind.entrance => 'For example: UPCAT',
      NorieExamKind.school => 'For example: Finals',
    };
    return Scaffold(
      body: Stack(children: [
        const Positioned.fill(child: NorieAmbientBackdrop()),
        SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: ListenableBuilder(
                listenable: _store,
                builder: (context, _) => ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                  children: [
                    Row(children: [
                      IconButton(
                        tooltip: 'Back',
                        onPressed: () => Navigator.of(context).maybePop(),
                        style: IconButton.styleFrom(
                          backgroundColor: NorieColors.surface,
                          side: const BorderSide(color: NorieColors.border),
                        ),
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text('Exam goal',
                            style: TextStyle(
                                fontSize: 21, fontWeight: FontWeight.w900)),
                      ),
                    ]),
                    const SizedBox(height: 18),
                    const Text(
                        'Pace counts available science lessons only, not your entire exam syllabus.'),
                    const SizedBox(height: 12),
                    const _Label('What are you preparing for?'),
                    const SizedBox(height: 10),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final k in NorieExamKind.values)
                        ChoiceChip(
                          label: Text(k.label),
                          selected: _kind == k,
                          onSelected: (_) => setState(() => _kind = k),
                        ),
                    ]),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _name,
                      maxLength: 30,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                          labelText: 'Exam name (optional)', hintText: hint),
                    ),
                    const SizedBox(height: 6),
                    NorieChunkyCard(
                      accent: NorieColors.cyan,
                      onTap: _pickDate,
                      semanticLabel: date == null
                          ? 'Choose exam date'
                          : 'Exam date ${_format(date)}. Change',
                      padding: const EdgeInsets.all(14),
                      child: Row(children: [
                        const Icon(Icons.event_rounded,
                            color: NorieColors.cyan),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                              date == null ? 'Choose exam date' : _format(date),
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w900)),
                        ),
                        const Icon(Icons.chevron_right_rounded,
                            color: NorieColors.cyan),
                      ]),
                    ),
                    if (_kind == NorieExamKind.board) ...[
                      const SizedBox(height: 6),
                      Row(children: [
                        const Expanded(
                          child: Text(
                              'Exam dates change, so Norie never guesses one. Check the official PRC schedule.',
                              style: TextStyle(
                                  color: NorieColors.textSecondary,
                                  fontSize: 12.5,
                                  height: 1.35)),
                        ),
                        TextButton(
                            onPressed: () => launchUrl(_prc,
                                mode: LaunchMode.externalApplication),
                            child: const Text('PRC site')),
                      ]),
                    ],
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: date == null ? null : _save,
                      icon: const Icon(Icons.flag_rounded),
                      label:
                          Text(_store.goal == null ? 'Set goal' : 'Save goal'),
                    ),
                    if (_store.goal != null)
                      TextButton(
                          onPressed: _remove, child: const Text('Remove goal')),
                    const SizedBox(height: 26),
                    const _Label('Daily study reminder'),
                    const SizedBox(height: 6),
                    _ReminderCard(
                      reminder: _store.reminder,
                      supported: NorieStudyReminders.instance.supported,
                      busy: _busy,
                      onToggle: _toggleReminder,
                      onPickTime: _pickTime,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  static String _format(DateTime d) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June', //
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Semantics(
        header: true,
        child: Text(text,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
      );
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard({
    required this.reminder,
    required this.supported,
    required this.busy,
    required this.onToggle,
    required this.onPickTime,
  });

  final NorieStudyReminder reminder;
  final bool supported;
  final bool busy;
  final ValueChanged<bool> onToggle;
  final VoidCallback onPickTime;

  @override
  Widget build(BuildContext context) {
    final time =
        TimeOfDay(hour: reminder.hour, minute: reminder.minute).format(context);
    return NorieChunkyCard(
      accent: NorieColors.violet,
      padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
      child: Column(children: [
        SwitchListTile(
          key: const ValueKey('study-reminder-switch'),
          contentPadding: EdgeInsets.zero,
          value: supported && reminder.enabled,
          onChanged: !supported || busy ? null : onToggle,
          title: const Text('Remind me to study',
              style: TextStyle(fontWeight: FontWeight.w900)),
          subtitle: Text(
              supported
                  ? 'Once a day, only on days you haven’t studied yet.'
                  : 'Reminders are on the Android app.',
              style: const TextStyle(
                  color: NorieColors.textSecondary, fontSize: 12.5)),
        ),
        if (supported)
          ListTile(
            contentPadding: EdgeInsets.zero,
            enabled: reminder.enabled,
            onTap: reminder.enabled ? onPickTime : null,
            leading: const Icon(Icons.schedule_rounded),
            title: const Text('Time'),
            trailing:
                Text(time, style: const TextStyle(fontWeight: FontWeight.w900)),
          ),
      ]),
    );
  }
}

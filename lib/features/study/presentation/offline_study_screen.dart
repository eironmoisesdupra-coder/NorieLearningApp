import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/account/curriculum_session_guard.dart';
import '../../../core/theme/norie_theme.dart';
import '../data/norie_study_service.dart';
import '../domain/offline_notes.dart';
import '../domain/offline_science.dart';
import 'study_set_screen.dart';

class OfflineStudyScreen extends StatefulWidget {
  const OfflineStudyScreen({super.key});

  @override
  State<OfflineStudyScreen> createState() => _OfflineStudyScreenState();
}

class _OfflineStudyScreenState extends State<OfflineStudyScreen>
    with CurriculumSessionGuard<OfflineStudyScreen> {
  final _question = TextEditingController();
  final _notes = TextEditingController();
  ScienceLesson? _lesson;
  String? _message;
  String? _quote;
  bool _fromNotes = false;
  bool _useModel = false;
  bool _busy = false;

  @override
  void dispose() {
    _question.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _clear() {
    _message = null;
    _quote = null;
    _lesson = null;
  }

  Future<void> _search() async {
    if (_busy || !curriculumSessionCurrent) return;
    FocusScope.of(context).unfocus();
    final question = _question.text.trim();
    setState(_clear);
    if (!_fromNotes) {
      setState(() {
        _lesson = findScienceLesson(question);
        if (_lesson == null) {
          _message = 'No matching lesson. Choose a topic below.';
        }
      });
      return;
    }
    setState(() => _busy = true);
    try {
      final answer = await answerFromNotes(
          notes: _notes.text, question: question, useDeviceModel: _useModel);
      if (!curriculumSessionCurrent) return;
      setState(() {
        _quote = answer;
        if (answer == null) {
          _message = 'No clear passage found. Try words from your notes.';
        }
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _open(bool flashcards) async {
    if (_busy || !curriculumSessionCurrent) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      final deck = await NorieStudyService.instance
          .generateScience(flashcards: flashcards, topic: _lesson?.id);
      if (!mounted || !curriculumSessionCurrent) return;
      await Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => StudySetScreen(studySet: deck)));
    } catch (_) {
      if (mounted) {
        setState(() => _message =
            'Could not open this deck. Check device storage and retry.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!curriculumSessionCurrent) return changedCurriculumSession;
    final lesson = _lesson;
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Offline study')),
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Text('On this device · No AI credits',
                style: TextStyle(color: NorieColors.cyan)),
            const SizedBox(height: 12),
            Wrap(spacing: 10, children: [
              for (final notes in [false, true])
                ChoiceChip(
                  label: Text(notes ? 'My notes' : 'Science'),
                  selected: notes == _fromNotes,
                  onSelected: _busy
                      ? null
                      : (_) => setState(() {
                            _fromNotes = notes;
                            _useModel = false;
                            _question.clear();
                            _clear();
                          }),
                ),
            ]),
            const SizedBox(height: 16),
            if (_fromNotes) ...[
              TextField(
                  controller: _notes,
                  enabled: !_busy,
                  minLines: 4,
                  maxLines: 7,
                  maxLength: 16000,
                  decoration: const InputDecoration(
                      labelText: 'Paste notes',
                      helperText: 'Not saved when you leave.',
                      helperMaxLines: 2),
                  onChanged: (_) => setState(_clear)),
              const SizedBox(height: 12),
            ],
            TextField(
                controller: _question,
                enabled: !_busy,
                maxLength: 1000,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _search(),
                onChanged: (_) => setState(_clear),
                decoration: InputDecoration(
                    labelText: _fromNotes
                        ? 'Ask about your notes'
                        : 'Find a science lesson',
                    hintText: _fromNotes ? null : 'What is density?',
                    counterText: '')),
            if (_fromNotes &&
                !kIsWeb &&
                const [
                  TargetPlatform.windows,
                  TargetPlatform.macOS,
                  TargetPlatform.linux
                ].contains(defaultTargetPlatform))
              SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Use local Ollama if needed'),
                  subtitle: const Text(
                      'Shares your question and up to six passages with Qwen 2.5 1.5B on this computer. Requires local installation.'),
                  value: _useModel,
                  onChanged: _busy
                      ? null
                      : (value) => setState(() {
                            _useModel = value;
                            _clear();
                          })),
            const SizedBox(height: 10),
            FilledButton.icon(
                onPressed: _busy ? null : _search,
                icon: const Icon(Icons.search),
                label: Text(_fromNotes ? 'Find passage' : 'Find lesson')),
            if (_busy) const LinearProgressIndicator(),
            if (_message != null)
              Semantics(liveRegion: true, child: Text(_message!)),
            const SizedBox(height: 16),
            if (_quote != null) ...[
              Text('From your notes', style: theme.titleMedium),
              SelectableText(_quote!),
            ],
            if (!_fromNotes) ...[
              if (lesson != null) ...[
                Text(lesson.title, style: theme.headlineSmall),
                const SizedBox(height: 8),
                Text(lesson.explanation),
                const SizedBox(height: 12),
                Text('Example', style: theme.titleMedium),
                Text(lesson.example),
                const SizedBox(height: 12),
                Text('Common mix-up', style: theme.titleMedium),
                Text(lesson.mixUp),
              ] else
                Text('Practice all eight topics', style: theme.titleLarge),
              const SizedBox(height: 12),
              OutlinedButton(
                  onPressed: _busy ? null : () => _open(false),
                  child: const Text('Open quiz')),
              OutlinedButton(
                  onPressed: _busy ? null : () => _open(true),
                  child: const Text('Open flashcards')),
              const SizedBox(height: 16),
              Text('Choose a topic', style: theme.titleMedium),
              Wrap(spacing: 8, children: [
                for (final item in scienceLessons)
                  ChoiceChip(
                    label: Text(item.title),
                    selected: lesson == item,
                    onSelected: _busy
                        ? null
                        : (selected) => setState(() {
                              _clear();
                              _lesson = selected ? item : null;
                              _question.text = _lesson?.title ?? '';
                            }),
                  )
              ]),
            ],
          ]),
        ),
      ))),
    );
  }
}

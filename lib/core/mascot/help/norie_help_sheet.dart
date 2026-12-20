import 'package:flutter/material.dart';

import '../../theme/norie_theme.dart';
import '../norie_app_context.dart';
import '../norie_mascot_controller.dart';
import '../../audio/norie_audio_manager.dart';
import '../norie_mascot_view.dart';
import '../norie_reaction_frame.dart';
import 'norie_help_models.dart';
import 'norie_help_service.dart';

class NorieHelpSheet extends StatefulWidget {
  const NorieHelpSheet({
    required this.contextSnapshot,
    required this.onClose,
    required this.onAction,
    super.key,
  });

  final NorieContextSnapshot contextSnapshot;
  final VoidCallback onClose;
  final ValueChanged<NorieHelpDestination> onAction;

  @override
  State<NorieHelpSheet> createState() => _NorieHelpSheetState();
}

class _NorieHelpSheetState extends State<NorieHelpSheet> {
  final TextEditingController _textController = TextEditingController();
  NorieHelpResponse? _response;
  bool _working = false;
  int _reply = 0;

  final _mascot = NorieMascotController()..idle();
  final _scroll = ScrollController();

  @override
  void dispose() {
    _mascot.dispose();
    _scroll.dispose();
    _textController.dispose();
    super.dispose();
  }

  Future<void> _ask([String? prompt]) async {
    if (_working) return;
    final text = prompt ?? _textController.text;
    FocusScope.of(context).unfocus();

    setState(() => _working = true);
    _mascot.think();

    NorieHelpResponse response;
    try {
      response = await NorieHelpService.instance.answer(
        NorieHelpRequest(
          text: text,
          context: widget.contextSnapshot,
        ),
      );
    } catch (_) {
      response = const NorieHelpResponse(
        kind: NorieHelpResponseKind.unavailable,
        text:
            'I could not answer that right now. You can still use the app normally or try one of the help topics below.',
      );
    }
    if (!mounted) return;
    setState(() {
      _working = false;
      _response = response;
      _reply++;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
    if (prompt == null && response.kind != NorieHelpResponseKind.unavailable) {
      _textController.clear();
    }
    _mascot.speak(response.text);
    NorieAudioManager.instance.playUiSelect();
  }

  void _close() {
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    final response = _response;
    final size = MediaQuery.sizeOf(context).width < 380 ? 92.0 : 116.0;

    return Material(
      color: Colors.black.withValues(alpha: .50),
      child: SafeArea(
        minimum:
            EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _close,
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Container(
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D1832),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: NorieColors.cyan.withValues(alpha: .35),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .35),
                        blurRadius: 30,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    controller: _scroll,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Ask Norie',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Offline navigation guide',
                                    style: TextStyle(
                                      color: NorieColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 6),
                            IconButton(
                              onPressed: _close,
                              tooltip: 'Close Norie help',
                              icon: const Icon(Icons.close_rounded),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Semantics(
                                  label: 'Ask Norie about this screen',
                                  button: true,
                                  child: InkWell(
                                    onTap: () => _ask('What can I do here?'),
                                    child: NorieReactionFrame(
                                      key: ValueKey(_reply),
                                      size: size,
                                      child: NorieMascotView(
                                          controller: _mascot, size: size),
                                    ),
                                  )),
                              const SizedBox(width: 8),
                              Expanded(
                                  child: Semantics(
                                      liveRegion: true,
                                      child: Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: const BoxDecoration(
                                          color: Color(0xffd7fbff),
                                          borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(18),
                                              bottomRight: Radius.circular(18),
                                              bottomLeft: Radius.circular(18)),
                                        ),
                                        child: Text(
                                            response?.text ??
                                                'Hi, I’m Norie! Where would you like to go?',
                                            style: const TextStyle(
                                                color: Color(0xff0d1832),
                                                height: 1.35,
                                                fontSize: 15)),
                                      ))),
                            ]),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _textController,
                          enabled: !_working,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _ask(),
                          decoration: InputDecoration(
                            hintText: 'Where to?',
                            prefixIcon:
                                const Icon(Icons.chat_bubble_outline_rounded),
                            suffixIcon: IconButton(
                              onPressed: _working ? null : _ask,
                              tooltip: 'Ask Norie',
                              icon: _working
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.arrow_upward_rounded),
                            ),
                          ),
                        ),
                        if (response != null) ...[
                          const SizedBox(height: 14),
                          if (response.quickActions.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final action in response.quickActions)
                                  ActionChip(
                                    avatar: const Icon(
                                      Icons.auto_awesome_rounded,
                                      size: 16,
                                    ),
                                    label: Text(action.label),
                                    onPressed: () =>
                                        widget.onAction(action.destination),
                                  ),
                              ],
                            ),
                          ],
                        ],
                        const SizedBox(height: 10),
                        if (response == null)
                          Wrap(spacing: 8, children: [
                            for (final prompt in [
                              'What can I do here?',
                              'Find lessons',
                              'My progress'
                            ])
                              ActionChip(
                                  label: Text(prompt),
                                  onPressed: () => _ask(prompt)),
                          ]),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

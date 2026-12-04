import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../domain/science_lesson.dart';

/// A bundled lesson photo with what to notice and where it comes from.
/// Tap the picture to zoom; tap the source line to open the original page.
class ScienceFigure extends StatelessWidget {
  const ScienceFigure(this.figure, {super.key, required this.accent});

  final LessonFigure figure;
  final Color accent;

  static const _maxHeight = 260.0;

  String get _host {
    final host = Uri.tryParse(figure.source)?.host ?? '';
    return host.startsWith('www.') ? host.substring(4) : host;
  }

  Future<void> _openSource(BuildContext context) async {
    final uri = Uri.tryParse(figure.source);
    final opened = uri != null &&
        await launchUrl(uri, mode: LaunchMode.externalApplication)
            .catchError((Object _) => false);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Could not open the source. It is ${figure.source}')));
    }
  }

  void _zoom(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute<void>(
        fullscreenDialog: true, builder: (_) => _FigureZoom(figure: figure)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: .72);
    return Container(
      key: ValueKey('figure:${figure.asset}'),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: .07),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: .28), width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          image: true,
          label: figure.alt,
          hint: 'Double tap to zoom',
          child: InkWell(
            onTap: () => _zoom(context),
            child: Stack(children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: _maxHeight),
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: .04),
                  child: Center(
                    child: Image.asset(
                      'assets/science/figures/${figure.asset}',
                      fit: BoxFit.contain,
                      excludeFromSemantics: true,
                      errorBuilder: (_, __, ___) => const SizedBox(
                          height: 120,
                          child: Center(
                              child: Icon(Icons.image_not_supported_rounded))),
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 8,
                bottom: 8,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: .55),
                      borderRadius: BorderRadius.circular(20)),
                  child: const Padding(
                    padding: EdgeInsets.all(6),
                    child: Icon(Icons.zoom_in_rounded,
                        size: 18, color: Colors.white),
                  ),
                ),
              ),
            ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.visibility_rounded, size: 18, color: accent),
            const SizedBox(width: 8),
            Expanded(
                child: Text(figure.caption,
                    style: const TextStyle(fontSize: 15, height: 1.4))),
          ]),
        ),
        Semantics(
          link: true,
          label: 'Image source: ${figure.author}, ${figure.license}, '
              'on $_host. Opens in your browser.',
          excludeSemantics: true,
          child: InkWell(
            key: ValueKey('figure-source:${figure.asset}'),
            onTap: () => _openSource(context),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 6, 14, 12),
              child: Row(children: [
                Icon(Icons.link_rounded, size: 16, color: muted),
                const SizedBox(width: 6),
                Expanded(
                  child: Text.rich(
                    TextSpan(children: [
                      TextSpan(text: '${figure.author} · ${figure.license} · '),
                      TextSpan(
                          text: _host,
                          style: TextStyle(
                              color: accent,
                              decoration: TextDecoration.underline,
                              decorationColor: accent)),
                    ]),
                    style: TextStyle(fontSize: 12.5, color: muted, height: 1.3),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}

class _FigureZoom extends StatelessWidget {
  const _FigureZoom({required this.figure});
  final LessonFigure figure;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          title: const Text('Look closer'),
        ),
        body: SafeArea(
          child: Column(children: [
            Expanded(
              child: InteractiveViewer(
                maxScale: 5,
                child: Center(
                  child: Semantics(
                    image: true,
                    label: figure.alt,
                    child: Image.asset('assets/science/figures/${figure.asset}',
                        fit: BoxFit.contain, excludeFromSemantics: true),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(figure.caption,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 15, height: 1.4)),
            ),
          ]),
        ),
      );
}

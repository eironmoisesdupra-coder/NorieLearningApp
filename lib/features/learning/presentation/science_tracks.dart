import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import 'anatomy_lab_placeholder_screen.dart';
import '../../science/data/chemistry_catalog.dart';
import '../../science/presentation/science_course_list.dart';
import '../../science/presentation/science_identity.dart';
import '../../science/presentation/science_plan_screen.dart';

/// The four Science fields available offline.
enum ScienceTrack {
  physics(
    'Physics',
    'Motion · Energy · Waves',
    ScienceIdentity.physics,
    Color(0xFF392909),
  ),
  chemistry(
    'Chemistry',
    'Matter · Bonds · Reactions',
    ScienceIdentity.chemistry,
    Color(0xFF07324B),
  ),
  biology(
    'Biology',
    'Cells · Genetics · Body systems',
    ScienceIdentity.biology,
    Color(0xFF0B3A24),
  ),
  earthSpace(
    'Earth & Space',
    'Earth · Climate · Universe',
    ScienceIdentity.earth,
    Color(0xFF093734),
  );

  const ScienceTrack(this.title, this.tagline, this.identity, this.deep);

  /// True once the field has real lessons a learner can open.
  int get lessonCount =>
      ScienceCatalog.places.values.where((p) => p.category == title).length;
  bool get ready => lessonCount > 0;
  static ScienceTrack forCategory(String category) =>
      values.firstWhere((t) => t.title == category);

  final String title;
  final String tagline;
  final ScienceIdentity identity;
  Color get accent => identity.accent;
  final Color deep;
}

class ScienceHubScreen extends StatelessWidget {
  const ScienceHubScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                children: const [
                  _TopBar(
                      title: 'Science',
                      subtitle: 'Senior high · Offline lessons'),
                  SizedBox(height: 18),
                  Text('Choose a field',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: NorieColors.textSecondary,
                          letterSpacing: .2)),
                  SizedBox(height: 12),
                  ScienceFieldGrid(),
                ],
              ),
            ),
          ),
        ),
      );
}

/// The four Science fields as cards, two columns on ordinary phones and one
/// on narrow screens or with large text. Learn shows it directly, so a learner
/// reaches a field in one tap.
class ScienceFieldGrid extends StatelessWidget {
  const ScienceFieldGrid({super.key, this.compact = false});

  /// Shorter cards, for the Learn tab.
  final bool compact;

  static void open(BuildContext context, ScienceTrack track) {
    NorieProgression.instance
      ..recordSubjectExplored('Science')
      ..recordSubjectExplored('Science: ${track.title}');
    Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => ScienceTrackScreen(track: track)));
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, c) {
        final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
        final columns = c.maxWidth >= 330 && scale < 1.35 ? 2 : 1;
        const gap = 12.0;
        final w = (c.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(spacing: gap, runSpacing: gap, children: [
          for (final t in ScienceTrack.values)
            SizedBox(
                width: w,
                child: _TrackCard(
                    track: t, compact: compact, onTap: () => open(context, t))),
        ]);
      });
}

class ScienceTrackScreen extends StatefulWidget {
  const ScienceTrackScreen({super.key, required this.track});

  final ScienceTrack track;

  @override
  State<ScienceTrackScreen> createState() => _ScienceTrackScreenState();
}

class _ScienceTrackScreenState extends State<ScienceTrackScreen> {
  static const _levels = [...ScienceCatalog.levels, 'College'];
  String _level = _levels.first;
  String? _period;

  @override
  void didUpdateWidget(ScienceTrackScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.track != widget.track) {
      _level = _levels.first;
      _period = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.track;
    final courses = ScienceCatalog.forLevel(t.title, _level);
    final periods = courses
        .expand((c) => c.units)
        .map((u) => u.period)
        .whereType<String>()
        .toSet();
    final count = courses
        .expand((c) => c.units)
        .where((u) => _period == null || u.period == _period)
        .expand((u) => u.lessons)
        .length;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
              children: [
                const _TopBar(
                    title: 'Science',
                    subtitle: 'Senior high · Offline lessons'),
                const SizedBox(height: 16),
                _TrackHero(track: t),
                const SizedBox(height: 22),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final l in _levels.where(
                      (l) => l != 'College' || t == ScienceTrack.chemistry))
                    ChoiceChip(
                      label: Text(l),
                      selected: _level == l,
                      selectedColor: t.accent.withValues(alpha: .22),
                      side: BorderSide(
                          color: _level == l
                              ? t.accent.withValues(alpha: .7)
                              : NorieColors.border),
                      onSelected: (_) => setState(() {
                        _level = l;
                        _period = null;
                      }),
                    ),
                ]),
                if (periods.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  const Text(
                      'Norie study sequence · Your school schedule may differ.',
                      style: TextStyle(
                          fontSize: 12, color: NorieColors.textSecondary)),
                  Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final period in [null, ...periods])
                      ChoiceChip(
                        label: Text(period ?? 'All'),
                        selected: _period == period,
                        onSelected: (_) => setState(() => _period = period),
                      ),
                  ]),
                ],
                const SizedBox(height: 16),
                if (t == ScienceTrack.chemistry && _level == 'College')
                  Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: t.accent.withValues(alpha: .08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: t.accent.withValues(alpha: .3)),
                    ),
                    child: Row(children: [
                      Icon(Icons.workspace_premium_rounded, color: t.accent),
                      const SizedBox(width: 10),
                      const Expanded(
                          child: Text(ChemistryCatalog.collegeNote,
                              style: TextStyle(height: 1.35))),
                    ]),
                  ),
                if (count > 0)
                  OutlinedButton.icon(
                    icon: const Icon(Icons.route_outlined),
                    label: Text('My $_level plan & starting check'),
                    onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                            builder: (_) => SciencePlanScreen(
                                field: t.title, grade: _level))),
                  ),
                if (count > 0)
                  Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                          'Available now · $count ${count == 1 ? 'lesson' : 'lessons'}',
                          style: TextStyle(color: t.accent))),
                if (courses.isNotEmpty)
                  ScienceCourseList(
                    key: ValueKey('courses:${t.title}:$_level:$_period'),
                    courses: courses,
                    period: _period,
                    category: t.title,
                    accent: t.accent,
                  )
                else
                  _ComingSoon(track: t, level: _level),
                if (t == ScienceTrack.biology) ...[
                  const SizedBox(height: 22),
                  const Text('Available now',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: NorieColors.textSecondary)),
                  const SizedBox(height: 10),
                  _ToolRow(
                    color: t.accent,
                    icon: Icons.accessibility_new_rounded,
                    title: '3D Anatomy Lab',
                    subtitle: 'Explore and identify structures',
                    onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                            builder: (_) =>
                                const AnatomyLabPlaceholderScreen())),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Row(children: [
        IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
          style: IconButton.styleFrom(
            backgroundColor: NorieColors.surface,
            side: const BorderSide(color: NorieColors.border),
          ),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        const SizedBox(width: 12),
        Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.w900, height: 1.1)),
            Text(subtitle,
                style: const TextStyle(
                    color: NorieColors.textSecondary, fontSize: 12)),
          ]),
        ),
      ]);
}

class _TrackCard extends StatelessWidget {
  const _TrackCard(
      {required this.track, required this.onTap, this.compact = false});

  final ScienceTrack track;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label:
            '${track.title}, ${track.ready ? 'lessons ready' : 'coming soon'}',
        excludeSemantics: true,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(24),
            child: Ink(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [track.deep, NorieColors.surface],
                ),
                border: Border.all(color: track.accent.withValues(alpha: .35)),
                boxShadow: [
                  BoxShadow(
                      color: track.accent.withValues(alpha: .10),
                      blurRadius: 24,
                      offset: const Offset(0, 10)),
                ],
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: compact ? 150 : 184),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          children: [
                            ScienceTrackIcon(
                                track: track, size: compact ? 52 : 64),
                            _Status(track: track),
                          ]),
                      SizedBox(height: compact ? 12 : 18),
                      Text(track.title,
                          style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              height: 1.15)),
                      const SizedBox(height: 5),
                      Text(track.tagline,
                          style: TextStyle(
                              color: track.accent.withValues(alpha: .9),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              height: 1.35)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}

/// "Ready" or "Soon", so nobody taps into an empty field by surprise.
class _Status extends StatelessWidget {
  const _Status({required this.track});

  final ScienceTrack track;

  @override
  Widget build(BuildContext context) {
    final ready = track.ready;
    final color = ready ? track.accent : NorieColors.textSecondary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: ready ? .18 : .10),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color.withValues(alpha: .45)),
      ),
      child: Text(ready ? '${track.lessonCount} LESSONS' : 'SOON',
          style: TextStyle(
              color: color,
              fontSize: 11.5,
              letterSpacing: .6,
              fontWeight: FontWeight.w900)),
    );
  }
}

class _TrackHero extends StatelessWidget {
  const _TrackHero({required this.track});

  final ScienceTrack track;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [track.deep, NorieColors.surface],
          ),
          border: Border.all(color: track.accent.withValues(alpha: .35)),
        ),
        child: Row(children: [
          ScienceTrackIcon(track: track, size: 76),
          const SizedBox(width: 18),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(track.title,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w900, height: 1.1)),
              const SizedBox(height: 6),
              Text(track.tagline,
                  style: TextStyle(
                      color: track.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ]),
          ),
        ]),
      );
}

class _ComingSoon extends StatelessWidget {
  const _ComingSoon({required this.track, required this.level});

  final ScienceTrack track;
  final String level;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        decoration: BoxDecoration(
          color: NorieColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: NorieColors.border),
        ),
        child: Column(children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: track.accent.withValues(alpha: .12),
              border: Border.all(color: track.accent.withValues(alpha: .35)),
            ),
            child:
                Icon(Icons.auto_stories_rounded, color: track.accent, size: 24),
          ),
          const SizedBox(height: 14),
          const Text('New lessons coming soon',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('$level ${track.title}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: NorieColors.textSecondary, fontSize: 12)),
        ]),
      );
}

class _ToolRow extends StatelessWidget {
  const _ToolRow({
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: NorieColors.surface,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: color.withValues(alpha: .3)),
            ),
            child: Row(children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  color: color.withValues(alpha: .15),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 15)),
                      Text(subtitle,
                          style: const TextStyle(
                              color: NorieColors.textSecondary, fontSize: 12)),
                    ]),
              ),
              const Icon(Icons.arrow_forward_rounded,
                  size: 18, color: NorieColors.textSecondary),
            ]),
          ),
        ),
      );
}

/// A custom-drawn emblem per specialisation, sitting in a glowing tile.
class ScienceTrackIcon extends StatelessWidget {
  const ScienceTrackIcon({super.key, required this.track, this.size = 56});

  final ScienceTrack track;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(size * .3),
          gradient: RadialGradient(
            center: const Alignment(-.3, -.4),
            radius: 1.1,
            colors: [
              track.accent.withValues(alpha: .32),
              track.accent.withValues(alpha: .06),
            ],
          ),
          border: Border.all(color: track.accent.withValues(alpha: .45)),
          boxShadow: [
            BoxShadow(
                color: track.accent.withValues(alpha: .22),
                blurRadius: size * .35),
          ],
        ),
        padding: EdgeInsets.all(size * .18),
        child: CustomPaint(painter: _EmblemPainter(track)),
      );
}

class _EmblemPainter extends CustomPainter {
  _EmblemPainter(this.track);

  final ScienceTrack track;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width;
    final line = Paint()
      ..color = track.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * .075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = track.accent;
    final soft = Paint()..color = track.accent.withValues(alpha: .35);
    switch (track) {
      case ScienceTrack.physics:
        _physics(canvas, s, line, fill);
      case ScienceTrack.chemistry:
        _chemistry(canvas, s, line, fill, soft);
      case ScienceTrack.biology:
        _biology(canvas, s, line, fill);
      case ScienceTrack.earthSpace:
        _earthSpace(canvas, s, line, fill, soft);
    }
  }

  // Pendulum swinging over a wave: mechanics + waves.
  void _physics(Canvas c, Size s, Paint line, Paint fill) {
    final w = s.width, h = s.height;
    c.drawLine(Offset(w * .2, h * .08), Offset(w * .8, h * .08), line);
    final bob = Offset(w * .68, h * .52);
    c.drawLine(Offset(w * .5, h * .08), bob, line..strokeWidth = w * .06);
    c.drawCircle(bob, w * .11, fill);
    final wave = Path()..moveTo(w * .02, h * .86);
    for (var i = 0; i <= 24; i++) {
      final x = w * (.02 + .96 * i / 24);
      wave.lineTo(x, h * .86 + math.sin(i / 24 * math.pi * 3) * h * .07);
    }
    c.drawPath(wave, line..strokeWidth = w * .07);
    final arc = Paint()
      ..color = line.color.withValues(alpha: .45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * .04
      ..strokeCap = StrokeCap.round;
    c.drawArc(Rect.fromCircle(center: Offset(w * .5, h * .08), radius: h * .48),
        math.pi * .3, math.pi * .4, false, arc);
  }

  // Erlenmeyer flask with rising bubbles.
  void _chemistry(Canvas c, Size s, Paint line, Paint fill, Paint soft) {
    final w = s.width, h = s.height;
    final liquid = Path()
      ..moveTo(w * .27, h * .66)
      ..lineTo(w * .73, h * .66)
      ..lineTo(w * .86, h * .92)
      ..lineTo(w * .14, h * .92)
      ..close();
    c.drawPath(liquid, soft);
    final flask = Path()
      ..moveTo(w * .38, h * .06)
      ..lineTo(w * .38, h * .38)
      ..lineTo(w * .12, h * .92)
      ..lineTo(w * .88, h * .92)
      ..lineTo(w * .62, h * .38)
      ..lineTo(w * .62, h * .06);
    c.drawPath(flask, line);
    c.drawLine(Offset(w * .3, h * .06), Offset(w * .7, h * .06), line);
    c.drawCircle(Offset(w * .44, h * .78), w * .055, fill);
    c.drawCircle(Offset(w * .58, h * .7), w * .04, fill);
    c.drawCircle(Offset(w * .5, h * .52), w * .03, fill);
  }

  // DNA double helix with base-pair rungs.
  void _biology(Canvas c, Size s, Paint line, Paint fill) {
    final w = s.width, h = s.height;
    final a = Path(), b = Path();
    const steps = 32;
    for (var i = 0; i <= steps; i++) {
      final t = i / steps;
      final y = h * (.04 + .92 * t);
      final dx = math.sin(t * math.pi * 2.2) * w * .3;
      final pa = Offset(w * .5 + dx, y), pb = Offset(w * .5 - dx, y);
      if (i == 0) {
        a.moveTo(pa.dx, pa.dy);
        b.moveTo(pb.dx, pb.dy);
      } else {
        a.lineTo(pa.dx, pa.dy);
        b.lineTo(pb.dx, pb.dy);
      }
    }
    final rung = Paint()
      ..color = line.color.withValues(alpha: .5)
      ..strokeWidth = w * .045
      ..strokeCap = StrokeCap.round;
    for (var i = 1; i < 7; i++) {
      final t = i / 7;
      final y = h * (.04 + .92 * t);
      final dx = math.sin(t * math.pi * 2.2) * w * .3;
      if (dx.abs() > w * .06) {
        c.drawLine(Offset(w * .5 + dx, y), Offset(w * .5 - dx, y), rung);
      }
    }
    c.drawPath(a, line);
    c.drawPath(b, line);
  }

  // Ringed planet with a small star.
  void _earthSpace(Canvas c, Size s, Paint line, Paint fill, Paint soft) {
    final w = s.width, h = s.height;
    final centre = Offset(w * .46, h * .56);
    final r = w * .27;
    c.drawCircle(centre, r, soft);
    c.drawCircle(centre, r, line);
    c.save();
    c.translate(centre.dx, centre.dy);
    c.rotate(-.35);
    final ring =
        Rect.fromCenter(center: Offset.zero, width: w * .98, height: h * .3);
    // Back half of the ring is hidden behind the planet.
    c.drawArc(ring, 0, math.pi, false, line);
    c.restore();
    final star = Offset(w * .84, h * .14);
    final sp = Path();
    for (var i = 0; i < 8; i++) {
      final ang = i * math.pi / 4 - math.pi / 2;
      final rad = i.isEven ? w * .11 : w * .035;
      final p = star + Offset(math.cos(ang) * rad, math.sin(ang) * rad);
      i == 0 ? sp.moveTo(p.dx, p.dy) : sp.lineTo(p.dx, p.dy);
    }
    sp.close();
    c.drawPath(sp, fill);
  }

  @override
  bool shouldRepaint(covariant _EmblemPainter old) => old.track != track;
}

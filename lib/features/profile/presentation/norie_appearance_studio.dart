import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../core/account/norie_account_service.dart';
import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../../core/progression/norie_adventure_progress.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_ambient_backdrop.dart';
import '../../../core/widgets/norie_animated_rank_badge.dart';
import '../../../core/widgets/norie_credit_coin.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../commerce/presentation/norie_shop_cosmetics.dart';
import '../data/norie_profile_appearance_store.dart';
import '../data/norie_profile_photo_store.dart';
import '../domain/norie_cosmetics.dart';
import '../domain/norie_profile_appearance.dart';

/// The learner's id for device-local things such as their photo.
String norieLearnerKey() => NorieAccountService.instance.user?.id ?? 'guest';

/// Profile studio: pick a profile picture, frame, background, nameplate and
/// effect from the collection. Locked items unlock with level and credits.
/// Changes stay a draft until Save; Back and Cancel discard them.
class NorieAppearanceStudio extends StatefulWidget {
  const NorieAppearanceStudio(
      {super.key,
      this.store,
      this.level,
      this.trophyIds,
      this.displayName = 'Norie Learner'});
  final NorieProfileAppearanceStore? store;
  final int? level;
  final Set<String>? trophyIds;
  final String displayName;
  @override
  State<NorieAppearanceStudio> createState() => _NorieAppearanceStudioState();
}

class _NorieAppearanceStudioState extends State<NorieAppearanceStudio> {
  late final NorieProfileAppearanceStore store;
  late NorieProfileAppearance draft;
  late List<NorieProfileAppearance> presets;
  late int revision;
  late final bool Function() _sessionCurrent;
  bool saving = false;
  String? message;

  int get level => widget.level ?? NorieProgression.instance.snapshot.level;
  int get ownedLevel => level > store.rankLevel ? level : store.rankLevel;
  Set<String> get trophies =>
      widget.trophyIds ?? NorieAdventureProgress.instance.trophyIds;
  Set<String> get unlocked => NorieProgression.instance.ownedShopItems;

  static const _rows = [
    (
      NorieCosmeticKind.picture,
      'Profile picture',
      Icons.account_circle_rounded
    ),
    (NorieCosmeticKind.frame, 'Frames', Icons.radio_button_checked_rounded),
    (NorieCosmeticKind.background, 'Backgrounds', Icons.wallpaper_rounded),
    (NorieCosmeticKind.nameplate, 'Nameplates', Icons.badge_rounded),
    (NorieCosmeticKind.effect, 'Effects', Icons.auto_awesome_rounded),
  ];

  @override
  void initState() {
    super.initState();
    store = widget.store ?? NorieProfileAppearanceStore.instance;
    draft = store.value;
    presets = List.of(store.presets);
    revision = store.revision;
    _sessionCurrent = NorieAccountService.instance.captureLearnerGuard();
  }

  String _equippedId(NorieCosmeticKind kind) => switch (kind) {
        NorieCosmeticKind.picture => draft.avatarId,
        NorieCosmeticKind.frame => draft.frameId,
        NorieCosmeticKind.background => draft.backgroundId,
        NorieCosmeticKind.nameplate => draft.nameplateId,
        NorieCosmeticKind.effect => draft.frameEffectId,
      };

  bool _owned(NorieCosmetic item) =>
      NorieCosmetics.owns(item, ownedLevel, unlocked) ||
      NorieAppearanceCatalog.itemsOf(store.value)
          .any((old) => old?.unlockId == item.unlockId);

  void _equip(NorieCosmetic item) => setState(() {
        message = null;
        draft = switch (item.kind) {
          NorieCosmeticKind.picture => draft.copyWith(avatarId: item.id),
          // A frame brings its matching colours with it.
          NorieCosmeticKind.frame =>
            draft.copyWith(frameId: item.id, paletteId: item.id),
          NorieCosmeticKind.background => draft.copyWith(backgroundId: item.id),
          NorieCosmeticKind.nameplate => draft.copyWith(nameplateId: item.id),
          NorieCosmeticKind.effect => draft.copyWith(frameEffectId: item.id),
        };
      });

  Future<void> _tap(NorieCosmetic item) async {
    if (saving) return;
    if (item.id == NorieCosmetics.photoId &&
        item.kind == NorieCosmeticKind.picture) {
      return _photo(item);
    }
    if (_owned(item)) return _equip(item);
    final unlockedNow = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: NorieColors.background,
      builder: (_) => _UnlockSheet(item: item, level: ownedLevel),
    );
    if (unlockedNow == true && mounted) _equip(item);
  }

  Future<void> _photo(NorieCosmetic item) async {
    final photos = NorieProfilePhotoStore.instance;
    final has = photos.photoFor(norieLearnerKey()) != null;
    if (has) {
      final choice = await showModalBottomSheet<String>(
        context: context,
        showDragHandle: true,
        backgroundColor: NorieColors.background,
        builder: (context) => SafeArea(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            ListTile(
                leading: const Icon(Icons.check_circle_rounded),
                title: const Text('Use my photo'),
                onTap: () => Navigator.pop(context, 'use')),
            ListTile(
                leading: const Icon(Icons.photo_library_rounded),
                title: const Text('Choose another photo'),
                onTap: () => Navigator.pop(context, 'pick')),
            ListTile(
                leading: const Icon(Icons.delete_outline_rounded),
                title: const Text('Remove my photo'),
                onTap: () => Navigator.pop(context, 'remove')),
            const SizedBox(height: 8),
          ]),
        ),
      );
      if (!mounted || choice == null) return;
      if (choice == 'use') return _equip(item);
      if (choice == 'remove') {
        await photos.clear();
        if (!mounted) return;
        if (draft.avatarId == NorieCosmetics.photoId) {
          setState(() => draft = draft.copyWith(avatarId: 'norie'));
        }
        return;
      }
    }
    try {
      final file = await FilePicker.pickFile(type: FileType.image);
      if (file == null) return;
      final size = file.lengthSync() ?? await file.length();
      if (size == null || size > NorieProfilePhotoStore.maxInputBytes) {
        throw const FormatException('Choose an image smaller than 15 MB.');
      }
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      await photos.save(norieLearnerKey(), bytes);
      if (mounted) _equip(item);
    } on FormatException catch (e) {
      if (mounted) setState(() => message = e.message);
    } catch (_) {
      if (mounted) {
        setState(() => message = 'Could not use that photo. Try another one.');
      }
    }
  }

  Future<void> save() async {
    setState(() {
      saving = true;
      message = null;
    });
    try {
      final saved = await store.save(draft,
          expectedRevision: revision,
          level: level,
          trophyIds: trophies,
          unlocked: unlocked,
          presets: presets,
          stillCurrent: _sessionCurrent);
      if (!mounted) return;
      if (saved) {
        Navigator.of(context).pop();
        return;
      }
      setState(() {
        message =
            'Your learner profile changed, or an item is no longer eligible. Close and reopen the studio before saving.';
      });
    } catch (_) {
      if (!mounted) return;
      // A failed local write remains retryable with the current draft revision.
      if (store.revision == revision + 1) revision = store.revision;
      setState(() {
        message = 'Could not save on this device. Please try Save again.';
      });
    }
    if (mounted) {
      setState(() {
        saving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = NorieAppearanceCatalog.bundleForLevel(ownedLevel);
    return Scaffold(
      body: Stack(children: [
        const Positioned.fill(
          child: NorieAmbientBackdrop(
              primary: NorieColors.violet, secondary: NorieColors.cyan),
        ),
        SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 16, 4),
                  child: Row(children: [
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
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text('Profile studio',
                            style: TextStyle(
                                fontSize: 21, fontWeight: FontWeight.w900)),
                      ),
                    ),
                    AnimatedBuilder(
                      animation: NorieProgression.instance,
                      builder: (context, _) => _Pill(
                        leading: const NorieCreditCoin(size: 16),
                        text: '${NorieProgression.instance.credits}',
                        color: NorieColors.magenta,
                      ),
                    ),
                    const SizedBox(width: 6),
                    _Pill(
                      leading: const Icon(Icons.star_rounded,
                          size: 16, color: NorieColors.cyan),
                      text: 'Lv $ownedLevel',
                      color: NorieColors.cyan,
                    ),
                  ]),
                ),
                Expanded(
                  child: AnimatedBuilder(
                    animation: Listenable.merge([
                      NorieProgression.instance,
                      NorieProfilePhotoStore.instance
                    ]),
                    builder: (context, _) => ListView(
                      padding: const EdgeInsets.fromLTRB(0, 8, 0, 20),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: NoriePopIn(
                            child: NorieAppearancePreview(
                                value: draft,
                                rankLevel: ownedLevel,
                                displayName: widget.displayName,
                                subtitle:
                                    'Level $ownedLevel · ${current.title}',
                                trophyLabels:
                                    draft.showcase.map(trophyLabel).toList()),
                          ),
                        ),
                        if (message != null)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                            child: Text(message!,
                                style: const TextStyle(
                                    color: Color(0xFFFBBF24),
                                    fontWeight: FontWeight.w700)),
                          ),
                        for (var i = 0; i < _rows.length; i++)
                          NoriePopIn(
                            index: i + 1,
                            child: _CollectionRow(
                              title: _rows[i].$2,
                              icon: _rows[i].$3,
                              items: NorieCosmetics.of(_rows[i].$1),
                              equippedId: _equippedId(_rows[i].$1),
                              owned: _owned,
                              level: ownedLevel,
                              accent: NorieAppearanceCatalog.accent(draft),
                              onTap: _tap,
                            ),
                          ),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(16, 18, 16, 0),
                          child: Text(
                              'Collection items are permanent once unlocked. They never change lesson access or XP.',
                              style: TextStyle(
                                  color: NorieColors.textSecondary,
                                  fontSize: 12)),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 14),
                  child: Row(children: [
                    TextButton(
                        onPressed:
                            saving ? null : () => Navigator.of(context).pop(),
                        child: const Text('Cancel')),
                    const SizedBox(width: 8),
                    Expanded(
                      child: NorieLedge(
                        color: NorieColors.cyan,
                        child: FilledButton.icon(
                          onPressed: saving ? null : save,
                          icon: const Icon(Icons.check_rounded),
                          label: Text(saving ? 'Saving…' : 'Save look'),
                          style: FilledButton.styleFrom(
                            backgroundColor: NorieColors.cyan,
                            foregroundColor: NorieColors.background,
                            minimumSize: const Size.fromHeight(50),
                            textStyle: const TextStyle(
                                fontWeight: FontWeight.w900, fontSize: 15),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                        ),
                      ),
                    ),
                  ]),
                ),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.leading, required this.text, required this.color});
  final Widget leading;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: color.withValues(alpha: .45)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          leading,
          const SizedBox(width: 5),
          Text(text,
              style: TextStyle(
                  color: color, fontWeight: FontWeight.w900, fontSize: 12)),
        ]),
      );
}

/// One collection category as a sideways-scrolling row that fades at both
/// edges.
class _CollectionRow extends StatelessWidget {
  const _CollectionRow({
    required this.title,
    required this.icon,
    required this.items,
    required this.equippedId,
    required this.owned,
    required this.level,
    required this.accent,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final List<NorieCosmetic> items;
  final String equippedId;
  final bool Function(NorieCosmetic) owned;
  final int level;
  final Color accent;
  final ValueChanged<NorieCosmetic> onTap;

  @override
  Widget build(BuildContext context) {
    final count = items.where(owned).length;
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(children: [
            Icon(icon, color: accent, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(title,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w900)),
            ),
            Text('$count/${items.length} owned',
                style: const TextStyle(
                    color: NorieColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700)),
          ]),
        ),
        const SizedBox(height: 8),
        SizedBox(
          // Room for larger text sizes, which the tiles use as-is.
          height: 176 +
              110 *
                  (MediaQuery.textScalerOf(context).scale(10) / 10 - 1)
                      .clamp(0.0, 1.5),
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (rect) => const LinearGradient(
              colors: [
                Colors.transparent,
                Colors.white,
                Colors.white,
                Colors.transparent
              ],
              stops: [0, .07, .93, 1],
            ).createShader(rect),
            child: ListView.separated(
              key: PageStorageKey('collection:$title'),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 4),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) => _CosmeticTile(
                item: items[i],
                equipped: items[i].id == equippedId,
                owned: owned(items[i]),
                level: level,
                accent: accent,
                onTap: () => onTap(items[i]),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

class _CosmeticTile extends StatelessWidget {
  const _CosmeticTile({
    required this.item,
    required this.equipped,
    required this.owned,
    required this.level,
    required this.accent,
    required this.onTap,
  });

  final NorieCosmetic item;
  final bool equipped;
  final bool owned;
  final int level;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final rarity = item.rarity;
    final levelMet = level >= item.level;
    final status = equipped
        ? 'Equipped'
        : owned
            ? 'Owned'
            : levelMet
                ? '${item.price} credits'
                : 'Level ${item.level}';
    return SizedBox(
      width: 112,
      child: NorieChunkyCard(
        accent: equipped ? const Color(0xFF34D399) : rarity.color,
        ledge: 4,
        radius: 18,
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
        onTap: onTap,
        semanticLabel:
            '${item.title}, ${rarity.label}, ${owned ? (equipped ? 'equipped' : 'owned') : 'locked, $status'}',
        child: ExcludeSemantics(
          child: Column(children: [
            Text(rarity.label.toUpperCase(),
                style: TextStyle(
                    color: rarity.color,
                    fontSize: 9,
                    letterSpacing: .8,
                    fontWeight: FontWeight.w900)),
            const SizedBox(height: 4),
            SizedBox(
              width: 64,
              height: 64,
              child: Stack(fit: StackFit.expand, children: [
                NorieCosmeticArt(item: item, accent: accent),
                if (!owned)
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xCC060B1A),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(Icons.lock_rounded,
                        color:
                            levelMet ? const Color(0xFFFBBF24) : Colors.white70,
                        size: 26),
                  ),
                if (equipped)
                  const Align(
                    alignment: Alignment.topRight,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Color(0xFF34D399),
                      child: Icon(Icons.check_rounded,
                          size: 14, color: NorieColors.background),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: 6),
            Text(item.title,
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontSize: 11.5, fontWeight: FontWeight.w800, height: 1.15)),
            const Spacer(),
            FittedBox(
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                if (!owned && levelMet) ...[
                  const NorieCreditCoin(size: 12, animate: false),
                  const SizedBox(width: 3),
                ],
                Text(status,
                    style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                        color: equipped
                            ? const Color(0xFF34D399)
                            : owned
                                ? NorieColors.textSecondary
                                : levelMet
                                    ? const Color(0xFFFBBF24)
                                    : Colors.white70)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Details for a locked item, with the level and credit requirements and an
/// unlock button. Pops `true` when the item was unlocked.
class _UnlockSheet extends StatefulWidget {
  const _UnlockSheet({required this.item, required this.level});
  final NorieCosmetic item;
  final int level;

  @override
  State<_UnlockSheet> createState() => _UnlockSheetState();
}

class _UnlockSheetState extends State<_UnlockSheet> {
  String? error;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final progression = NorieProgression.instance;
    final levelMet = widget.level >= item.level;
    final enough = progression.credits >= item.price;
    final rarity = item.rarity;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          SizedBox(
              width: 96,
              height: 96,
              child: NorieCosmeticArt(item: item, accent: rarity.color)),
          const SizedBox(height: 10),
          NorieBadge(rarity.label.toUpperCase(), color: rarity.color),
          const SizedBox(height: 6),
          Text(item.title,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
          const SizedBox(height: 14),
          _Requirement(
            met: levelMet,
            icon: Icons.star_rounded,
            text: 'Reach Level ${item.level}',
            detail: 'You are Level ${widget.level}',
          ),
          const SizedBox(height: 8),
          _Requirement(
            met: enough,
            icon: Icons.toll_rounded,
            text: '${item.price} Norie Credits',
            detail: 'You have ${progression.credits}',
          ),
          if (error != null) ...[
            const SizedBox(height: 10),
            Text(error!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Color(0xFFFBBF24), fontWeight: FontWeight.w700)),
          ],
          const SizedBox(height: 16),
          NorieLedge(
            color: rarity.color,
            child: FilledButton.icon(
              onPressed: levelMet && enough
                  ? () {
                      final reason = progression.unlockCosmetic(
                          unlockId: item.unlockId,
                          title: item.title,
                          price: item.price,
                          level: item.level);
                      if (reason == null) {
                        Navigator.pop(context, true);
                      } else {
                        setState(() => error = reason);
                      }
                    }
                  : null,
              icon:
                  Icon(levelMet ? Icons.lock_open_rounded : Icons.lock_rounded),
              label: Text(!levelMet
                  ? 'Reach Level ${item.level} first'
                  : enough
                      ? 'Unlock for ${item.price} credits'
                      : 'Need ${item.price - progression.credits} more credits'),
              style: FilledButton.styleFrom(
                backgroundColor: rarity.color,
                foregroundColor: NorieColors.background,
                minimumSize: const Size.fromHeight(50),
                textStyle:
                    const TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
              'Earn credits by finishing lessons, with a bonus for perfect ones.',
              textAlign: TextAlign.center,
              style: TextStyle(color: NorieColors.textSecondary, fontSize: 12)),
        ]),
      ),
    );
  }
}

class _Requirement extends StatelessWidget {
  const _Requirement(
      {required this.met,
      required this.icon,
      required this.text,
      required this.detail});
  final bool met;
  final IconData icon;
  final String text;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final color = met ? const Color(0xFF34D399) : const Color(0xFFFB7185);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: .5)),
      ),
      child: Row(children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child:
              Text(text, style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
        Flexible(
          child: Text(detail,
              textAlign: TextAlign.right,
              style: const TextStyle(
                  color: NorieColors.textSecondary, fontSize: 12)),
        ),
        const SizedBox(width: 6),
        Icon(met ? Icons.check_circle_rounded : Icons.cancel_rounded,
            color: color, size: 18),
      ]),
    );
  }
}

/// Art for a collection item: a picture, a frame ring, a background swatch,
/// a nameplate or an effect.
class NorieCosmeticArt extends StatelessWidget {
  const NorieCosmeticArt({super.key, required this.item, required this.accent});
  final NorieCosmetic item;
  final Color accent;

  @override
  Widget build(BuildContext context) => switch (item.kind) {
        NorieCosmeticKind.picture =>
          NoriePictureArt(avatarId: item.id, color: accent, round: false),
        NorieCosmeticKind.frame => Center(
            child: NoriePfp(
                avatarId: 'norie',
                frame: item,
                effectId: 'none',
                color: accent,
                size: 60)),
        NorieCosmeticKind.background => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: item.colors),
              border: Border.all(color: Colors.white24),
            ),
            child: CustomPaint(
              painter: _NorieProfileSurfacePainter(item.id, 'none', accent,
                  radius: 16, scale: .45),
              child: Icon(item.icon, color: accent.withValues(alpha: .8)),
            ),
          ),
        NorieCosmeticKind.nameplate => Center(
            child: FittedBox(
              child: _NorieNameplate(id: item.id, color: accent, name: 'Name'),
            ),
          ),
        NorieCosmeticKind.effect => Center(
            child: NoriePfp(
                avatarId: 'norie',
                frame: NorieCosmetics.frames.first,
                effectId: item.id,
                color: accent,
                size: 52)),
      };
}

/// A profile picture by id: bundled art, a drawn symbol or the learner's own
/// photo (falls back to Norie when there is none).
class NoriePictureArt extends StatelessWidget {
  const NoriePictureArt(
      {super.key,
      required this.avatarId,
      required this.color,
      this.round = true});
  final String avatarId;
  final Color color;
  final bool round;

  @override
  Widget build(BuildContext context) {
    final item = NorieCosmetics.find(NorieCosmeticKind.picture, avatarId);
    Widget art;
    if (Norie2DPortraits.ids.contains(avatarId)) {
      // Norie pictures are the 2D Norie, drawn, not the old PNG art.
      art = Norie2DPortraits.picture(avatarId);
    } else if (avatarId == NorieCosmetics.photoId) {
      final photo = NorieProfilePhotoStore.instance.photoFor(norieLearnerKey());
      art = photo == null
          ? (round
              ? Norie2DPortraits.picture('norie')
              : Container(
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: color.withValues(alpha: .5)),
                  ),
                  child: Icon(Icons.add_a_photo_rounded, color: color),
                ))
          : Image.memory(photo, fit: BoxFit.cover, gaplessPlayback: true);
    } else if (item?.asset != null) {
      final crest = item!.asset!.contains('ranking/') ||
          item.asset!.contains('achievements/');
      art = Image.asset(item.asset!,
          fit: crest ? BoxFit.cover : BoxFit.contain, cacheWidth: 256);
    } else {
      art = CustomPaint(painter: _NorieSymbolPainter(avatarId, color));
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(round ? 999 : 16),
      child: ColoredBox(color: const Color(0xFF121B35), child: art),
    );
  }
}

/// The round profile picture inside its frame ring, with the chosen effect.
class NoriePfp extends StatelessWidget {
  const NoriePfp({
    super.key,
    required this.avatarId,
    required this.frame,
    required this.effectId,
    required this.color,
    this.size = 96,
    this.frameOverride,
  });

  final String avatarId;
  final NorieCosmetic frame;
  final String effectId;
  final Color color;
  final double size;

  /// A shop frame colour, when one is equipped.
  final Color? frameOverride;

  @override
  Widget build(BuildContext context) {
    final ring = size * (frame.level >= 30 ? .075 : .055);
    final colors = frameOverride != null
        ? [frameOverride!, frameOverride!]
        : frame.colors.isEmpty
            ? [color, color]
            : [...frame.colors, frame.colors.first];
    final glow = switch (effectId) {
      'glow' => .45,
      'orbit' => .55,
      'prism' => .7,
      _ => 0.0,
    };
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(ring),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(colors: colors),
        boxShadow: [
          BoxShadow(
              color: NorieMotion.shade(colors.first, .6),
              offset: Offset(0, size * .05)),
          if (glow > 0)
            BoxShadow(
                color: colors.first.withValues(alpha: glow),
                blurRadius: size * .35,
                spreadRadius: effectId == 'prism' ? size * .04 : 0),
        ],
      ),
      child: Container(
        padding: EdgeInsets.all(size * .02),
        decoration: const BoxDecoration(
            shape: BoxShape.circle, color: NorieColors.background),
        child: NoriePictureArt(avatarId: avatarId, color: color),
      ),
    );
  }
}

/// The profile card: picture, nameplate, rank and background.
class NorieAppearancePreview extends StatelessWidget {
  const NorieAppearancePreview(
      {super.key,
      required this.value,
      required this.displayName,
      required this.subtitle,
      this.trophyLabels = const [],
      this.rankLevel,
      this.shopFrameId,
      this.shopBadgeId,
      this.shopThemeId});
  final NorieProfileAppearance value;
  final int? rankLevel;
  final String? shopFrameId, shopBadgeId, shopThemeId;
  final String displayName, subtitle;
  final List<String> trophyLabels;

  @override
  Widget build(BuildContext context) {
    final color = NorieShopCosmetics.themeColor(shopThemeId) ??
        NorieAppearanceCatalog.accent(value);
    final shopBadge = NorieShopCosmetics.badgeLabel(shopBadgeId);
    final frame = NorieCosmetics.find(NorieCosmeticKind.frame, value.frameId) ??
        NorieCosmetics.frames.first;
    final background =
        NorieCosmetics.find(NorieCosmeticKind.background, value.backgroundId) ??
            NorieCosmetics.backgrounds.first;
    final picture =
        NorieCosmetics.find(NorieCosmeticKind.picture, value.avatarId);
    return Semantics(
      label:
          '$displayName profile card: ${picture?.title ?? 'Norie'} picture, ${frame.title}',
      child: NorieChunkyCard(
        accent: color,
        radius: 26,
        ledge: 6,
        padding: EdgeInsets.zero,
        colors: [
          Color.alphaBlend(
              color.withValues(alpha: .16), background.colors.first),
          NorieShopCosmetics.themeTail(shopThemeId) ?? background.colors.last,
        ],
        child: CustomPaint(
          painter: _NorieProfileSurfacePainter(
              value.backgroundId, value.frameEffectId, color),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(Icons.shield_rounded, color: color, size: 18),
                const SizedBox(width: 7),
                const Expanded(
                    child: Text('PLAYER CARD',
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w900))),
                for (final opacity in [.3, .6, 1.0])
                  Transform(
                      transform: Matrix4.skewX(-.32),
                      child: Container(
                          width: 6,
                          height: 14,
                          margin: const EdgeInsets.only(left: 4),
                          color: color.withValues(alpha: opacity))),
              ]),
              const SizedBox(height: 14),
              Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 18,
                  runSpacing: 12,
                  children: [
                    Stack(clipBehavior: Clip.none, children: [
                      NorieBob(
                        cycles: 1,
                        height: 4,
                        child: NoriePfp(
                          avatarId: value.avatarId,
                          frame: frame,
                          effectId: value.frameEffectId,
                          color: color,
                          size: 96,
                          frameOverride:
                              NorieShopCosmetics.frameColor(shopFrameId),
                        ),
                      ),
                      if (rankLevel != null)
                        Positioned(
                            bottom: -5,
                            right: -8,
                            child: NorieAnimatedRankBadge(
                                level: rankLevel!, size: 44, animate: false)),
                    ]),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width < 420 ||
                              MediaQuery.textScalerOf(context).scale(14) > 19
                          ? double.infinity
                          : 200,
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        _NorieNameplate(
                            id: value.nameplateId,
                            color: color,
                            name: displayName),
                        const SizedBox(height: 6),
                        Text(subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: Color(0xFFD8E6FF),
                                fontWeight: FontWeight.w700)),
                      ]),
                    ),
                  ]),
              if (shopBadge != null || trophyLabels.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  if (shopBadge != null)
                    NorieBadge(shopBadge,
                        color: color,
                        icon: NorieShopCosmetics.badgeIcon(shopBadgeId)),
                  for (final label in trophyLabels)
                    NorieBadge(label,
                        color: const Color(0xFFFBBF24),
                        icon: Icons.emoji_events_rounded),
                ]),
              ],
            ]),
          ),
        ),
      ),
    );
  }
}

String trophyLabel(String id) {
  final kind = id.split(':').first;
  final parts = id.split(':').skip(1).join(':').split('.');
  if (parts.length < 2 || parts.first.isEmpty) {
    return switch (kind) {
      'improvement' => 'Improvement badge',
      'mastery' => 'Retained mastery badge',
      'chapter' => 'Chapter challenge badge',
      _ => 'Earned trophy',
    };
  }
  // Trophies from the retired Grade 1–12 maps keep a readable label.
  final subjectName = parts.first
      .split('-')
      .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');
  final subject = subjectName.toLowerCase();
  final gradeId = parts[1].split(':').first;
  final grade = gradeId == 'college'
      ? 'College'
      : gradeId.replaceFirst(RegExp(r'^g'), 'Grade ');
  if (kind == 'boss') {
    final chapter = RegExp(r':chapter-(\d+):').firstMatch(id)?.group(1);
    return '$grade $subjectName · ${chapter == null ? 'Boss' : 'Chapter $chapter'} knowledge card';
  }
  final award = switch (kind) {
    'expanded' => 'Extended path',
    'improvement' => 'Improvement',
    'mastery' => 'Retained mastery',
    'path-mastery' => 'Whole-path mastery',
    'chapter' => 'Chapter challenge',
    _ => const ['science', 'mathematics', 'english'].contains(subject)
        ? 'Original map complete'
        : 'Grade complete',
  };
  final prefix =
      '$grade ${subjectName[0].toUpperCase()}${subjectName.substring(1)}';
  return '$prefix · $award';
}

IconData avatarIcon(String id) => switch (id) {
      'comet' => Icons.auto_awesome_rounded,
      'leaf' => Icons.eco_rounded,
      'orbit' => Icons.public_rounded,
      'prism' => Icons.diamond_outlined,
      _ => Icons.face_rounded,
    };

class _NorieNameplate extends StatelessWidget {
  const _NorieNameplate(
      {required this.id, required this.color, required this.name});
  final String id, name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final icon = switch (id) {
      'curious' => Icons.auto_awesome_outlined,
      'scholar' => Icons.school_outlined,
      'specialist' => Icons.verified_outlined,
      'master' => Icons.workspace_premium_outlined,
      _ => Icons.explore_outlined,
    };
    final radius = switch (id) {
      'curious' => const BorderRadius.horizontal(right: Radius.circular(24)),
      'scholar' => BorderRadius.circular(4),
      'specialist' => const BorderRadius.vertical(bottom: Radius.circular(20)),
      'master' => BorderRadius.circular(10),
      _ => const BorderRadius.horizontal(right: Radius.circular(10)),
    };
    final plain = Text(name,
        style:
            TextStyle(color: color, fontSize: 23, fontWeight: FontWeight.w900));
    // The starting plate is the name alone: a bordered box with an icon read
    // like a text field waiting to be typed in. Earned plates keep a frame.
    if (!const {'curious', 'scholar', 'specialist', 'master'}.contains(id)) {
      return Semantics(
          label: NorieAppearanceCatalog.nameplates[id], child: plain);
    }
    return Semantics(
      label: NorieAppearanceCatalog.nameplates[id],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .10),
          borderRadius: radius,
          border: Border.all(
              color: color.withValues(alpha: .4),
              width: id == 'master' ? 2 : 1),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 8),
          Flexible(child: plain),
        ]),
      ),
    );
  }
}

/// Static decorations remain offline and do not introduce motion behind text.
class _NorieProfileSurfacePainter extends CustomPainter {
  const _NorieProfileSurfacePainter(this.background, this.effect, this.color,
      {this.radius = 26, this.scale = 1});
  final String background, effect;
  final Color color;
  final double radius;

  /// Shrinks the fixed-position decorations for small swatches.
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.clipRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)));
    final k = scale;
    final paint = Paint()..color = color.withValues(alpha: .24);
    if (background == 'stars' || background == 'constellation') {
      final points = <Offset>[
        Offset(size.width * .72, 24 * k),
        Offset(size.width * .89, 51 * k),
        Offset(size.width * .78, 93 * k),
        Offset(size.width * .95, 123 * k),
        Offset(size.width * .64, 139 * k),
      ];
      if (background == 'constellation') {
        paint
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1;
        final path = Path()..moveTo(points.first.dx, points.first.dy);
        for (final point in points.skip(1)) {
          path.lineTo(point.dx, point.dy);
        }
        canvas.drawPath(path, paint);
        paint.style = PaintingStyle.fill;
      }
      for (final point in points) {
        canvas.drawCircle(point, 2.5, paint);
        if (background == 'stars') {
          canvas.drawLine(point - const Offset(5, 0),
              point + const Offset(5, 0), paint..strokeWidth = 1);
          canvas.drawLine(
              point - const Offset(0, 5), point + const Offset(0, 5), paint);
        }
      }
    } else if (background == 'aurora') {
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14 * k;
      for (var i = 0; i < 3; i++) {
        paint.color = [
          color,
          const Color(0xFF82E8C7),
          const Color(0xFFA6BCFF)
        ][i]
            .withValues(alpha: .10);
        final y = (25.0 + i * 29) * k;
        canvas.drawPath(
            Path()
              ..moveTo(size.width * .60, y)
              ..cubicTo(size.width * .75, y - 30 * k, size.width * .8,
                  y + 45 * k, size.width + 15, y - 8 * k),
            paint);
      }
    }
    if (effect == 'orbit') {
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = color.withValues(alpha: .65);
      canvas.drawOval(const Rect.fromLTWH(8, 29, 108, 66), paint);
      canvas.drawCircle(const Offset(109, 42), 4,
          Paint()..color = color.withValues(alpha: .85));
    } else if (effect == 'prism') {
      final bounds = (Offset.zero & size).deflate(4);
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..shader = const SweepGradient(colors: [
          Color(0xFFFFE39E),
          Color(0xFFD7BEFF),
          Color(0xFFFFBAD6),
          Color(0xFF65DBEF),
          Color(0xFFFFE39E),
        ]).createShader(bounds);
      canvas.drawRRect(
          RRect.fromRectAndRadius(bounds, const Radius.circular(22)), paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_NorieProfileSurfacePainter oldDelegate) =>
      background != oldDelegate.background ||
      effect != oldDelegate.effect ||
      color != oldDelegate.color ||
      radius != oldDelegate.radius ||
      scale != oldDelegate.scale;
}

/// Original code-native avatar artwork, bundled with the app and usable offline.
class _NorieSymbolPainter extends CustomPainter {
  const _NorieSymbolPainter(this.symbol, this.color);
  final String symbol;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = math.min(size.width, size.height) * .36;
    final paint = Paint()..color = color;
    canvas.drawCircle(
        center, radius * 1.25, Paint()..color = color.withValues(alpha: .09));
    if (symbol == 'leaf') {
      final leaf = Path()
        ..moveTo(center.dx - radius * .7, center.dy + radius * .7)
        ..cubicTo(
            center.dx - radius,
            center.dy - radius,
            center.dx + radius * .4,
            center.dy - radius,
            center.dx + radius,
            center.dy - radius)
        ..cubicTo(
            center.dx + radius,
            center.dy + radius * .6,
            center.dx,
            center.dy + radius,
            center.dx - radius * .7,
            center.dy + radius * .7);
      canvas.drawPath(leaf, paint);
      canvas.drawLine(
          center + Offset(-radius * .65, radius * .8),
          center + Offset(radius * .55, -radius * .55),
          Paint()
            ..color = const Color(0xFF13283A)
            ..strokeWidth = 3
            ..strokeCap = StrokeCap.round);
    } else if (symbol == 'orbit') {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(-.5);
      canvas.drawOval(
          Rect.fromCenter(
              center: Offset.zero, width: radius * 2.5, height: radius * 1.2),
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3);
      canvas.drawCircle(Offset.zero, radius * .65, paint);
      canvas.drawCircle(Offset(radius, -radius * .35), radius * .16,
          Paint()..color = Colors.white);
      canvas.restore();
    } else if (symbol == 'prism') {
      final top = center + Offset(0, -radius),
          left = center + Offset(-radius, 0),
          bottom = center + Offset(0, radius),
          right = center + Offset(radius, 0);
      canvas.drawPath(
          Path()
            ..moveTo(top.dx, top.dy)
            ..lineTo(left.dx, left.dy)
            ..lineTo(bottom.dx, bottom.dy)
            ..lineTo(right.dx, right.dy)
            ..close(),
          paint);
      canvas.drawPath(
          Path()
            ..moveTo(top.dx, top.dy)
            ..lineTo(center.dx, center.dy)
            ..lineTo(right.dx, right.dy)
            ..close(),
          Paint()..color = Colors.white.withValues(alpha: .35));
      canvas.drawPath(
          Path()
            ..moveTo(left.dx, left.dy)
            ..lineTo(center.dx, center.dy)
            ..lineTo(bottom.dx, bottom.dy)
            ..close(),
          Paint()..color = const Color(0xFF111E42).withValues(alpha: .25));
    } else {
      final star = Path();
      for (var i = 0; i < 8; i++) {
        final angle = i * math.pi / 4 - math.pi / 2;
        final r = i.isEven ? radius : radius * .32;
        final point = center + Offset(math.cos(angle) * r, math.sin(angle) * r);
        if (i == 0) {
          star.moveTo(point.dx, point.dy);
        } else {
          star.lineTo(point.dx, point.dy);
        }
      }
      canvas.drawPath(star..close(), paint);
      canvas.drawCircle(center + Offset(radius * .85, -radius * .75),
          radius * .13, Paint()..color = Colors.white);
      canvas.drawLine(
          center + Offset(-radius * .7, radius * .8),
          center + Offset(-radius * 1.2, radius * 1.1),
          Paint()
            ..color = color.withValues(alpha: .5)
            ..strokeWidth = 3
            ..strokeCap = StrokeCap.round);
    }
  }

  @override
  bool shouldRepaint(_NorieSymbolPainter oldDelegate) =>
      symbol != oldDelegate.symbol || color != oldDelegate.color;
}

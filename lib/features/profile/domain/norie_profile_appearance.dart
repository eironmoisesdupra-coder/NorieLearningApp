import 'package:flutter/material.dart';
import 'norie_cosmetics.dart';
import 'norie_explorer_appearance.dart';

/// Cosmetic choices only. No learning history is included in this display value.
@immutable
class NorieProfileAppearance {
  const NorieProfileAppearance(
      {this.explorer = const NorieExplorerAppearance(),
      this.avatarId = 'norie',
      this.frameId = 'explorer',
      this.paletteId = 'explorer',
      this.poseId = 'welcome',
      this.backgroundId = 'plain',
      this.nameplateId = 'explorer',
      this.frameEffectId = 'none',
      this.accentIndex = 0,
      this.showcase = const []});
  final NorieExplorerAppearance explorer;
  final String avatarId, frameId, paletteId, poseId;
  final String backgroundId, nameplateId, frameEffectId;
  final int accentIndex;
  final List<String> showcase;
  NorieProfileAppearance copyWith(
          {NorieExplorerAppearance? explorer,
          String? avatarId,
          String? frameId,
          String? paletteId,
          String? poseId,
          String? backgroundId,
          String? nameplateId,
          String? frameEffectId,
          int? accentIndex,
          List<String>? showcase}) =>
      NorieProfileAppearance(
          explorer: explorer ?? this.explorer,
          avatarId: avatarId ?? this.avatarId,
          frameId: frameId ?? this.frameId,
          paletteId: paletteId ?? this.paletteId,
          poseId: poseId ?? this.poseId,
          backgroundId: backgroundId ?? this.backgroundId,
          nameplateId: nameplateId ?? this.nameplateId,
          frameEffectId: frameEffectId ?? this.frameEffectId,
          accentIndex: accentIndex ?? this.accentIndex,
          showcase: List.unmodifiable(showcase ?? this.showcase));
  Map<String, dynamic> toJson() => {
        'explorer': explorer.toJson(),
        'avatar': avatarId,
        'frame': frameId,
        'palette': paletteId,
        'pose': poseId,
        'background': backgroundId,
        'nameplate': nameplateId,
        'frame_effect': frameEffectId,
        'accent': accentIndex,
        'showcase': List<String>.of(showcase)
      };
  static NorieProfileAppearance fromJson(Object? raw) {
    if (raw is! Map) {
      throw const FormatException('Appearance must be an object.');
    }
    const fields = {
      'explorer',
      'avatar',
      'frame',
      'palette',
      'pose',
      'background',
      'nameplate',
      'frame_effect',
      'accent',
      'showcase'
    };
    if (raw.keys.any((key) => key is! String || !fields.contains(key))) {
      throw const FormatException('Unknown appearance fields.');
    }
    String choice(String key, String fallback, Iterable<String> choices) {
      final value = raw[key] ?? fallback;
      if (value is! String || !choices.contains(value)) {
        throw FormatException('Unknown appearance $key.');
      }
      return value;
    }

    final palette =
        choice('palette', 'explorer', NorieAppearanceCatalog.bundleIds);
    final accent = raw['accent'] ?? 0;
    final showcase = raw['showcase'] ?? <String>[];
    if (accent is! int ||
        accent < 0 ||
        accent > 2 ||
        showcase is! List ||
        showcase.length > 5 ||
        showcase.any((e) => e is! String || e.length > 180) ||
        showcase.toSet().length != showcase.length) {
      throw const FormatException('Invalid appearance accent or showcase.');
    }
    return NorieProfileAppearance(
        explorer: NorieExplorerAppearance.fromJson(raw['explorer']),
        avatarId:
            choice('avatar', 'norie', NorieAppearanceCatalog.avatars.keys),
        frameId: choice('frame', 'explorer', NorieAppearanceCatalog.bundleIds),
        paletteId: palette,
        poseId: choice('pose', 'welcome', NorieAppearanceCatalog.poses.keys),
        backgroundId: choice(
            'background', 'plain', NorieAppearanceCatalog.backgrounds.keys),
        nameplateId: choice(
            'nameplate', 'explorer', NorieAppearanceCatalog.nameplates.keys),
        frameEffectId: choice(
            'frame_effect', 'none', NorieAppearanceCatalog.frameEffects.keys),
        accentIndex: accent,
        showcase: List<String>.unmodifiable(showcase));
  }
}

class NorieRankBundle {
  const NorieRankBundle(
      this.id,
      this.title,
      this.level,
      this.avatar,
      this.pose,
      this.colors,
      this.showcaseCapacity,
      this.presetCapacity,
      this.mapTrailStyle,
      this.celebrationStyle,
      this.nameplateStyle,
      this.profileEffect);
  final String id, title, avatar, pose;
  final String mapTrailStyle, celebrationStyle, nameplateStyle, profileEffect;
  final int level, showcaseCapacity, presetCapacity;
  final List<Color> colors;
}

abstract final class NorieAppearanceCatalog {
  static const bundles = [
    NorieRankBundle(
        'explorer',
        'Rookie',
        1,
        'norie',
        'welcome',
        [Color(0xFF65DBEF), Color(0xFF82E8C7), Color(0xFFA6BCFF)],
        1,
        1,
        'Classic stepping stones',
        'Simple star burst',
        'Rookie tab',
        'Soft cyan edge'),
    NorieRankBundle(
        'curious',
        'Explorer',
        5,
        'comet',
        'study',
        [Color(0xFFBAA0FF), Color(0xFFFFB2DB), Color(0xFF9CCCFF)],
        2,
        2,
        'Comet trail',
        'Curiosity spark',
        'Explorer ribbon',
        'Violet shimmer'),
    NorieRankBundle(
        'scholar',
        'Scholar',
        15,
        'leaf',
        'celebrate',
        [Color(0xFF96E7B5), Color(0xFF8AE3DD), Color(0xFFD3E991)],
        3,
        3,
        'Scholar lantern trail',
        'Laurel celebration',
        'Scholar plaque',
        'Emerald glow'),
    NorieRankBundle(
        'specialist',
        'Expert',
        30,
        'orbit',
        'study',
        [Color(0xFFFFCA84), Color(0xFFFFABA8), Color(0xFFF5DC93)],
        4,
        4,
        'Orbit trail',
        'Orbit ring celebration',
        'Expert crest',
        'Orbit halo'),
    NorieRankBundle(
        'master',
        'Professor',
        50,
        'prism',
        'celebrate',
        [Color(0xFFFFE39E), Color(0xFFD7BEFF), Color(0xFFFFBAD6)],
        5,
        5,
        'Prismatic trail',
        'Prism finale',
        'Professor crest',
        'Prismatic profile aura'),
  ];
  static Iterable<String> get bundleIds => bundles.map((b) => b.id);

  /// Profile pictures, from the collection catalog.
  static final Map<String, String> avatars = {
    for (final item in NorieCosmetics.pictures) item.id: item.title
  };
  static const poses = {
    'welcome': 'Welcome',
    'study': 'Study',
    'celebrate': 'Celebrate'
  };
  static const backgrounds = {
    'plain': 'Classic navy',
    'stars': 'Star field',
    'aurora': 'Aurora',
    'constellation': 'Constellation'
  };
  static const nameplates = {
    'explorer': 'Rookie tab',
    'curious': 'Explorer ribbon',
    'scholar': 'Scholar plaque',
    'specialist': 'Expert crest',
    'master': 'Professor crest'
  };
  static const frameEffects = {
    'none': 'None',
    'glow': 'Glow',
    'orbit': 'Orbit halo',
    'prism': 'Prismatic aura'
  };
  static Map<String, int> _levels(NorieCosmeticKind kind) =>
      {for (final item in NorieCosmetics.of(kind)) item.id: item.level};
  static final _backgroundLevels = _levels(NorieCosmeticKind.background);
  static final _nameplateLevels = _levels(NorieCosmeticKind.nameplate);
  static final _frameEffectLevels = _levels(NorieCosmeticKind.effect);
  static NorieRankBundle bundle(String id) =>
      bundles.firstWhere((b) => b.id == id);
  static NorieRankBundle bundleForLevel(int level) =>
      bundles.lastWhere((b) => b.level <= level, orElse: () => bundles.first);
  static int avatarLevel(String id) =>
      NorieCosmetics.find(NorieCosmeticKind.picture, id)?.level ?? 99;
  static int poseLevel(String id) => id == 'welcome'
      ? 1
      : id == 'study'
          ? 5
          : 15;
  static Color accent(NorieProfileAppearance value) =>
      bundle(value.paletteId).colors[value.accentIndex.clamp(0, 2)];

  /// The collection items [value] uses, one per kind.
  static List<NorieCosmetic?> itemsOf(NorieProfileAppearance value) => [
        NorieCosmetics.find(NorieCosmeticKind.picture, value.avatarId),
        NorieCosmetics.find(NorieCosmeticKind.frame, value.frameId),
        NorieCosmetics.find(NorieCosmeticKind.background, value.backgroundId),
        NorieCosmetics.find(NorieCosmeticKind.nameplate, value.nameplateId),
        NorieCosmetics.find(NorieCosmeticKind.effect, value.frameEffectId),
      ];

  /// Whether [value] may be saved. With [unlocked] (economy item ids), paid
  /// items must also have been unlocked with credits; items already in
  /// [grandfathered] (the learner's saved look) stay usable.
  static bool canEquip(
          NorieProfileAppearance value, int level, Set<String> trophies,
          {Set<String>? unlocked, NorieProfileAppearance? grandfathered}) =>
      (unlocked == null ||
          itemsOf(value).every((item) =>
              item != null &&
              (NorieCosmetics.owns(item, level, unlocked) ||
                  grandfathered != null &&
                      itemsOf(grandfathered)
                          .any((old) => old?.unlockId == item.unlockId)))) &&
      avatarLevel(value.avatarId) <= level &&
      bundle(value.frameId).level <= level &&
      bundle(value.paletteId).level <= level &&
      poseLevel(value.poseId) <= level &&
      _backgroundLevels.containsKey(value.backgroundId) &&
      _backgroundLevels[value.backgroundId]! <= level &&
      _nameplateLevels.containsKey(value.nameplateId) &&
      _nameplateLevels[value.nameplateId]! <= level &&
      _frameEffectLevels.containsKey(value.frameEffectId) &&
      _frameEffectLevels[value.frameEffectId]! <= level &&
      value.accentIndex >= 0 &&
      value.accentIndex < 3 &&
      value.showcase.length <= bundleForLevel(level).showcaseCapacity &&
      value.showcase.toSet().length == value.showcase.length &&
      value.showcase.every(trophies.contains);
}

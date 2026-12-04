import 'package:flutter/material.dart';

import '../../../core/assets/norie_assets.dart';

/// What a collection item changes on the profile card.
enum NorieCosmeticKind { picture, frame, background, nameplate, effect }

/// How special an item is. Rarer items need a higher level and cost more.
enum NorieRarity {
  common('Common', Color(0xFF9CA9C4)),
  rare('Rare', Color(0xFF38BDF8)),
  epic('Epic', Color(0xFFC084FC)),
  legendary('Legendary', Color(0xFFFBBF24)),
  mythic('Mythic', Color(0xFFF472B6));

  const NorieRarity(this.label, this.color);
  final String label;
  final Color color;

  static NorieRarity forLevel(int level) => level >= 50
      ? mythic
      : level >= 30
          ? legendary
          : level >= 15
              ? epic
              : level >= 5
                  ? rare
                  : common;
}

/// One collectible. Free items unlock by level alone; the rest also cost
/// Norie Credits once the level is reached.
@immutable
class NorieCosmetic {
  const NorieCosmetic(
    this.kind,
    this.id,
    this.title, {
    required this.level,
    required this.price,
    this.asset,
    this.icon,
    this.colors = const [],
  });

  final NorieCosmeticKind kind;
  final String id;
  final String title;
  final int level;
  final int price;

  /// Picture art, for profile pictures drawn from bundled images.
  final String? asset;

  /// Icon used on the collection tile when there is no picture art.
  final IconData? icon;
  final List<Color> colors;

  NorieRarity get rarity => NorieRarity.forLevel(level);
  bool get free => price == 0;

  /// The economy item id recorded when this item is unlocked with credits.
  String get unlockId => 'cosmetic:${kind.name}:$id';
}

/// The profile collection. Prices and levels rise with rarity:
/// Common (Lv 1–4, free–50), Rare (Lv 5–14, 100–200), Epic (Lv 15–29,
/// 300–500), Legendary (Lv 30–49, 600–1000), Mythic (Lv 50, 1200–1500).
/// Learners earn 10 credits for a first lesson completion and 20 more for a
/// perfect one, so a Mythic item is a long-term goal.
abstract final class NorieCosmetics {
  /// A learner-chosen photo from the device. Free; stays on the device.
  static const photoId = 'photo';

  static const pictures = [
    NorieCosmetic(NorieCosmeticKind.picture, 'norie', 'Norie',
        level: 1, price: 0, asset: NorieAssets.mascotBase),
    NorieCosmetic(NorieCosmeticKind.picture, photoId, 'Your photo',
        level: 1, price: 0, icon: Icons.add_a_photo_rounded),
    NorieCosmetic(NorieCosmeticKind.picture, 'norie-study', 'Study Norie',
        level: 1, price: 0, asset: NorieAssets.mascotStudying),
    NorieCosmetic(NorieCosmeticKind.picture, 'comet', 'Comet',
        level: 5, price: 100, icon: Icons.auto_awesome_rounded),
    NorieCosmetic(NorieCosmeticKind.picture, 'norie-cheer', 'Cheering Norie',
        level: 6, price: 120, asset: NorieAssets.mascotCelebrating),
    NorieCosmetic(NorieCosmeticKind.picture, 'star-badge', 'Star Crest',
        level: 9, price: 180, asset: 'assets/achievements/star_badge.png'),
    NorieCosmetic(NorieCosmeticKind.picture, 'leaf', 'Leaf',
        level: 15, price: 300, icon: Icons.eco_rounded),
    NorieCosmetic(NorieCosmeticKind.picture, 'flame-badge', 'Flame Crest',
        level: 18, price: 380, asset: 'assets/achievements/Flame_badge.png'),
    NorieCosmetic(NorieCosmeticKind.picture, 'atom-crest', 'Atom Crest',
        level: 22, price: 450, asset: 'assets/ranking/Specialist_rank.png'),
    NorieCosmetic(NorieCosmeticKind.picture, 'mind-crest', 'Curious Mind',
        level: 25, price: 500, asset: 'assets/ranking/curiousmind_rank.png'),
    NorieCosmetic(NorieCosmeticKind.picture, 'orbit', 'Orbit',
        level: 30, price: 650, icon: Icons.blur_circular_rounded),
    NorieCosmetic(
        NorieCosmeticKind.picture, 'graduation-badge', 'Graduation Crest',
        level: 33,
        price: 750,
        asset: 'assets/achievements/graduation_badge.png'),
    NorieCosmetic(NorieCosmeticKind.picture, 'book-crest', 'Open Book Crest',
        level: 38, price: 850, asset: 'assets/ranking/scholar_rank.png'),
    NorieCosmetic(NorieCosmeticKind.picture, 'compass-crest', 'Compass Crest',
        level: 42, price: 900, asset: 'assets/ranking/Explorer_rank.png'),
    NorieCosmetic(NorieCosmeticKind.picture, 'diamond-badge', 'Diamond Crest',
        level: 45, price: 1000, asset: 'assets/achievements/Diamond_badge.png'),
    NorieCosmetic(NorieCosmeticKind.picture, 'prism', 'Prism',
        level: 50, price: 1200, icon: Icons.diamond_rounded),
    NorieCosmetic(NorieCosmeticKind.picture, 'grand-crest', 'Grand Crest',
        level: 50, price: 1500, asset: 'assets/ranking/Master_rank.png'),
  ];

  static const frames = [
    NorieCosmetic(NorieCosmeticKind.frame, 'explorer', 'Rookie Ring',
        level: 1,
        price: 0,
        colors: [Color(0xFF65DBEF), Color(0xFF82E8C7), Color(0xFFA6BCFF)]),
    NorieCosmetic(NorieCosmeticKind.frame, 'curious', 'Explorer Ring',
        level: 5,
        price: 100,
        colors: [Color(0xFFBAA0FF), Color(0xFFFFB2DB), Color(0xFF9CCCFF)]),
    NorieCosmetic(NorieCosmeticKind.frame, 'scholar', 'Scholar Laurel',
        level: 15,
        price: 300,
        colors: [Color(0xFF96E7B5), Color(0xFF8AE3DD), Color(0xFFD3E991)]),
    NorieCosmetic(NorieCosmeticKind.frame, 'specialist', 'Expert Crest',
        level: 30,
        price: 600,
        colors: [Color(0xFFFFCA84), Color(0xFFFFABA8), Color(0xFFF5DC93)]),
    NorieCosmetic(NorieCosmeticKind.frame, 'master', 'Professor Prism',
        level: 50,
        price: 1200,
        colors: [Color(0xFFFFE39E), Color(0xFFD7BEFF), Color(0xFFFFBAD6)]),
  ];

  static const backgrounds = [
    NorieCosmetic(NorieCosmeticKind.background, 'plain', 'Classic Navy',
        level: 1,
        price: 0,
        icon: Icons.square_rounded,
        colors: [Color(0xFF171632), Color(0xFF101B36)]),
    NorieCosmetic(NorieCosmeticKind.background, 'stars', 'Star Field',
        level: 5,
        price: 120,
        icon: Icons.star_rounded,
        colors: [Color(0xFF202A55), Color(0xFF0E1433)]),
    NorieCosmetic(NorieCosmeticKind.background, 'aurora', 'Aurora',
        level: 15,
        price: 350,
        icon: Icons.waves_rounded,
        colors: [Color(0xFF173D46), Color(0xFF2B1D58)]),
    NorieCosmetic(
        NorieCosmeticKind.background, 'constellation', 'Constellation',
        level: 30,
        price: 700,
        icon: Icons.hub_rounded,
        colors: [Color(0xFF2A2148), Color(0xFF0B1A3A)]),
  ];

  static const nameplates = [
    NorieCosmetic(NorieCosmeticKind.nameplate, 'explorer', 'Rookie Tab',
        level: 1, price: 0, icon: Icons.explore_outlined),
    NorieCosmetic(NorieCosmeticKind.nameplate, 'curious', 'Explorer Ribbon',
        level: 5, price: 100, icon: Icons.auto_awesome_outlined),
    NorieCosmetic(NorieCosmeticKind.nameplate, 'scholar', 'Scholar Plaque',
        level: 15, price: 300, icon: Icons.school_outlined),
    NorieCosmetic(NorieCosmeticKind.nameplate, 'specialist', 'Expert Crest',
        level: 30, price: 600, icon: Icons.verified_outlined),
    NorieCosmetic(NorieCosmeticKind.nameplate, 'master', 'Professor Crest',
        level: 50, price: 1200, icon: Icons.workspace_premium_outlined),
  ];

  static const effects = [
    NorieCosmetic(NorieCosmeticKind.effect, 'none', 'No Effect',
        level: 1, price: 0, icon: Icons.block_rounded),
    NorieCosmetic(NorieCosmeticKind.effect, 'glow', 'Soft Glow',
        level: 5, price: 150, icon: Icons.light_mode_rounded),
    NorieCosmetic(NorieCosmeticKind.effect, 'orbit', 'Orbit Halo',
        level: 30, price: 650, icon: Icons.blur_on_rounded),
    NorieCosmetic(NorieCosmeticKind.effect, 'prism', 'Prismatic Aura',
        level: 50, price: 1400, icon: Icons.flare_rounded),
  ];

  static List<NorieCosmetic> of(NorieCosmeticKind kind) => switch (kind) {
        NorieCosmeticKind.picture => pictures,
        NorieCosmeticKind.frame => frames,
        NorieCosmeticKind.background => backgrounds,
        NorieCosmeticKind.nameplate => nameplates,
        NorieCosmeticKind.effect => effects,
      };

  static NorieCosmetic? find(NorieCosmeticKind kind, String id) {
    for (final item in of(kind)) {
      if (item.id == id) return item;
    }
    return null;
  }

  static Iterable<NorieCosmetic> get all => NorieCosmeticKind.values.expand(of);

  /// Whether [item] can be equipped: the level is reached and it is free or
  /// was unlocked with credits ([unlocked] holds economy item ids).
  static bool owns(NorieCosmetic item, int level, Set<String> unlocked) =>
      level >= item.level && (item.free || unlocked.contains(item.unlockId));
}

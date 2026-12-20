import 'package:flutter/material.dart';
import '../../../core/theme/norie_theme.dart';
import '../domain/norie_shop_models.dart';
import 'norie_shop_cosmetics.dart';

class ShopCollectible extends StatelessWidget {
  const ShopCollectible(this.item, {super.key});
  final NorieShopItem item;

  @override
  Widget build(BuildContext context) {
    final color = NorieShopCosmetics.frameColor(item.id) ??
        NorieShopCosmetics.themeColor(item.id) ??
        NorieCommerceArt.itemColor(item);
    return ExcludeSemantics(
        child: SizedBox.square(
            dimension: 120,
            child: CustomPaint(
              painter: _CollectiblePainter(item.type, color),
              child: Center(
                  child: Icon(
                      switch (item.type) {
                        NorieShopItemType.profileFrame => Icons.person_rounded,
                        NorieShopItemType.badge =>
                          NorieShopCosmetics.badgeIcon(item.id),
                        NorieShopItemType.consumable => Icons.bolt_rounded,
                        NorieShopItemType.theme => Icons.landscape_rounded,
                      },
                      size: 44,
                      color: Colors.white,
                      shadows: const [
                    Shadow(
                        color: Colors.black54,
                        offset: Offset(0, 3),
                        blurRadius: 4)
                  ])),
            )));
  }
}

class _CollectiblePainter extends CustomPainter {
  const _CollectiblePainter(this.type, this.color);
  final NorieShopItemType type;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width / 2, size.height / 2);
    final dark = Color.lerp(color, const Color(0xff101441), .7)!;
    final light = Color.lerp(color, Colors.white, .64)!;
    final paint = Paint();
    const gold = Color(0xffffce62);
    void enamel(Path path, Color tint) {
      canvas.drawShadow(path, Colors.black, 5, false);
      paint.shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [light, tint, dark],
          stops: const [0, .38, 1]).createShader(path.getBounds());
      canvas.drawPath(path, paint);
      paint.shader = null;
      canvas.drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..color = light);
    }

    switch (type) {
      case NorieShopItemType.consumable:
        final shield = Path()
          ..moveTo(0, -46)
          ..lineTo(40, -30)
          ..quadraticBezierTo(39, 25, 0, 47)
          ..quadraticBezierTo(-39, 25, -40, -30)
          ..close();
        enamel(shield, gold);
        canvas.save();
        canvas.scale(.8);
        enamel(shield, color);
        canvas.clipPath(shield);
        canvas.drawRect(
            const Rect.fromLTWH(0, -46, 40, 94), paint..color = Colors.black26);
        canvas.restore();
      case NorieShopItemType.profileFrame:
        enamel(
            Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: 39)),
            color);
        canvas.drawCircle(Offset.zero, 32, paint..color = dark);
        canvas.save();
        canvas.rotate(-.55);
        canvas.drawOval(
            const Rect.fromLTRB(-54, -15, 54, 15),
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2
              ..color = color);
        canvas.drawCircle(const Offset(-51, 5), 5, paint..color = gold);
        canvas.restore();
      case NorieShopItemType.badge:
        for (final side in [-1.0, 1.0]) {
          canvas.save();
          canvas.scale(side, 1);
          canvas.drawPath(
              Path()
                ..moveTo(0, 16)
                ..lineTo(14, 52)
                ..lineTo(23, 40)
                ..lineTo(38, 42)
                ..lineTo(24, 10)
                ..close(),
              paint..color = color);
          canvas.restore();
        }
        enamel(
            Path()
              ..addPolygon(const [
                Offset(0, -44),
                Offset(35, -22),
                Offset(35, 18),
                Offset(0, 38),
                Offset(-35, 18),
                Offset(-35, -22)
              ], true),
            gold);
        enamel(
            Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: 29)),
            color);
      case NorieShopItemType.theme:
        for (final angle in [-.34, .21]) {
          canvas.save();
          canvas.rotate(angle);
          enamel(
              Path()
                ..addRRect(RRect.fromRectAndRadius(
                    const Rect.fromLTRB(-31, -39, 31, 39),
                    const Radius.circular(8))),
              angle < 0
                  ? (color == NorieColors.cyan
                      ? NorieColors.violet
                      : NorieColors.magenta)
                  : color);
          canvas.restore();
        }
    }
    for (final point in [const Offset(40, -34), const Offset(-42, 28)]) {
      canvas.drawPath(
          (Path()
                ..moveTo(0, -9)
                ..lineTo(2, -2)
                ..lineTo(7, 0)
                ..lineTo(2, 2)
                ..lineTo(0, 9)
                ..lineTo(-2, 2)
                ..lineTo(-7, 0)
                ..lineTo(-2, -2)
                ..close())
              .shift(point),
          paint..color = light);
    }
  }

  @override
  bool shouldRepaint(_CollectiblePainter oldDelegate) =>
      type != oldDelegate.type || color != oldDelegate.color;
}

/// Small, offline illustrations using the same symbols as the usable reward.
class NorieCommerceArt extends StatelessWidget {
  const NorieCommerceArt(
      {super.key, required this.icon, required this.color, this.frame = false});
  final IconData icon;
  final Color color;
  final bool frame;

  static IconData itemIcon(NorieShopItem item) => switch (item.type) {
        NorieShopItemType.consumable => Icons.shield_rounded,
        NorieShopItemType.profileFrame => Icons.person_rounded,
        NorieShopItemType.badge => item.id == 'badge-atom'
            ? Icons.science_rounded
            : Icons.local_fire_department_rounded,
        NorieShopItemType.theme => Icons.palette_rounded,
      };
  static Color itemColor(NorieShopItem item) =>
      item.id.contains('ember') || item.id.contains('streak')
          ? NorieColors.orange
          : item.id.contains('violet')
              ? NorieColors.violet
              : NorieColors.cyan;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
      child: SizedBox(
          width: 112,
          height: 112,
          child: Stack(alignment: Alignment.center, children: [
            Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(colors: [
                      color.withValues(alpha: .35),
                      color.withValues(alpha: 0)
                    ]))),
            Transform.rotate(
                angle: .2,
                child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(frame ? 36 : 22),
                        border: Border.all(
                            color: color.withValues(alpha: .45), width: 2)))),
            Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                    shape: frame ? BoxShape.circle : BoxShape.rectangle,
                    borderRadius: frame ? null : BorderRadius.circular(18),
                    gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          color.withValues(alpha: .45),
                          NorieColors.surface
                        ]),
                    border: Border.all(color: color, width: 2),
                    boxShadow: [
                      BoxShadow(
                          color: color.withValues(alpha: .2), blurRadius: 18)
                    ]),
                child: Icon(icon, color: Colors.white, size: 36)),
            Positioned(
                top: 12,
                right: 12,
                child:
                    Icon(Icons.auto_awesome_rounded, color: color, size: 22)),
            Positioned(
                bottom: 17,
                left: 16,
                child: Icon(Icons.star_rounded,
                    color: color.withValues(alpha: .7), size: 12)),
          ])));
}

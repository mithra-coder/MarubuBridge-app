import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../domain/craft_category.dart';

/// Renders rich, offline-ready cultural artwork for each traditional craft.
class CraftArtworkBanner extends StatelessWidget {
  const CraftArtworkBanner({
    super.key,
    required this.category,
    this.height = 148,
    this.borderRadius = const BorderRadius.vertical(top: Radius.circular(20)),
  });

  final CraftCategory category;
  final double height;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    category.primaryColor,
                    category.secondaryColor.withValues(alpha: 0.88),
                  ],
                ),
              ),
            ),
            CustomPaint(
              painter: _CraftPatternPainter(style: category.artworkStyle),
            ),
            Positioned(
              left: 14,
              top: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.28),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  category.difficulty,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 14,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  category.icon,
                  color: Colors.white,
                  size: 26,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CraftPatternPainter extends CustomPainter {
  const _CraftPatternPainter({required this.style});

  final CraftArtworkStyle style;

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final fillPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..style = PaintingStyle.fill;

    switch (style) {
      case CraftArtworkStyle.handloomWeave:
        const step = 22.0;
        for (double x = 0; x < size.width; x += step) {
          canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
        }
        for (double y = 0; y < size.height; y += step) {
          canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
        }
      case CraftArtworkStyle.terracottaPottery:
        final center = Offset(size.width * 0.55, size.height * 0.55);
        for (var r = 24.0; r <= 120.0; r += 22.0) {
          canvas.drawCircle(center, r, linePaint);
        }
      case CraftArtworkStyle.madhubaniFolk:
        final center = Offset(size.width * 0.5, size.height * 0.55);
        for (var i = 0; i < 10; i++) {
          canvas.save();
          canvas.translate(center.dx, center.dy);
          canvas.rotate(i * (math.pi / 5));
          canvas.drawOval(
            const Rect.fromLTWH(-12, -64, 24, 52),
            i.isEven ? linePaint : fillPaint,
          );
          canvas.restore();
        }
      case CraftArtworkStyle.bronzeCasting:
        final center = Offset(size.width * 0.5, size.height * 0.65);
        for (var i = 1; i <= 4; i++) {
          canvas.drawArc(
            Rect.fromCircle(center: center, radius: i * 26.0),
            math.pi,
            math.pi,
            false,
            linePaint,
          );
        }
      case CraftArtworkStyle.indigoBlockPrint:
        for (double x = 24; x < size.width; x += 48) {
          for (double y = 24; y < size.height; y += 44) {
            final diamond = Path()
              ..moveTo(x, y - 12)
              ..lineTo(x + 12, y)
              ..lineTo(x, y + 12)
              ..lineTo(x - 12, y)
              ..close();
            canvas.drawPath(diamond, fillPaint);
            canvas.drawPath(diamond, linePaint);
          }
        }
      case CraftArtworkStyle.rosewoodInlay:
        for (double x = -40; x < size.width + 40; x += 36) {
          canvas.drawLine(
            Offset(x, 0),
            Offset(x + 60, size.height),
            linePaint,
          );
          canvas.drawLine(
            Offset(x + 60, 0),
            Offset(x, size.height),
            linePaint,
          );
        }
    }
  }

  @override
  bool shouldRepaint(covariant _CraftPatternPainter oldDelegate) =>
      oldDelegate.style != style;
}

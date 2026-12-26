import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../domain/onboarding_page_data.dart';

/// Animated cultural motif artwork for each onboarding screen.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({
    super.key,
    required this.data,
    required this.pageOffset,
  });

  final OnboardingPageData data;

  /// Normalized distance from center (-1.0 to 1.0) for smooth parallax.
  final double pageOffset;

  @override
  Widget build(BuildContext context) {
    final clamped = pageOffset.clamp(-1.0, 1.0);
    final scale = 1.0 - (clamped.abs() * 0.14);
    final opacity = (1.0 - (clamped.abs() * 0.55)).clamp(0.0, 1.0);

    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Transform.translate(
          offset: Offset(clamped * 32, 0),
          child: SizedBox(
            height: 250,
            width: 250,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(240, 240),
                  painter: _CulturalMotifPainter(
                    motif: data.motifType,
                    primary: data.primaryColor,
                    accent: data.accentColor,
                  ),
                ),
                Container(
                  width: 92,
                  height: 92,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: data.primaryColor,
                    boxShadow: [
                      BoxShadow(
                        color: data.primaryColor.withValues(alpha: 0.32),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Icon(
                    data.icon,
                    size: 42,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CulturalMotifPainter extends CustomPainter {
  const _CulturalMotifPainter({
    required this.motif,
    required this.primary,
    required this.accent,
  });

  final OnboardingMotif motif;
  final Color primary;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;

    final haloPaint = Paint()
      ..color = primary.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, haloPaint);

    final ringPaint = Paint()
      ..color = accent.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final innerPaint = Paint()
      ..color = primary.withValues(alpha: 0.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;

    switch (motif) {
      case OnboardingMotif.kolamWeave:
        // Interlocking rotated squares (traditional kolam symmetry)
        for (var i = 0; i < 2; i++) {
          canvas.save();
          canvas.translate(center.dx, center.dy);
          canvas.rotate(i * (math.pi / 4));
          final rect = Rect.fromCenter(
            center: Offset.zero,
            width: radius * 1.45,
            height: radius * 1.45,
          );
          canvas.drawRRect(
            RRect.fromRectAndRadius(rect, const Radius.circular(18)),
            i == 0 ? ringPaint : innerPaint,
          );
          canvas.restore();
        }
      case OnboardingMotif.potteryWheel:
        // Concentric wheel rings + radial spokes
        canvas.drawCircle(center, radius * 0.92, ringPaint);
        canvas.drawCircle(center, radius * 0.70, innerPaint);
        for (var i = 0; i < 8; i++) {
          final angle = i * (math.pi / 4);
          final p1 = Offset(
            center.dx + math.cos(angle) * (radius * 0.56),
            center.dy + math.sin(angle) * (radius * 0.56),
          );
          final p2 = Offset(
            center.dx + math.cos(angle) * (radius * 0.92),
            center.dy + math.sin(angle) * (radius * 0.92),
          );
          canvas.drawLine(p1, p2, innerPaint);
        }
      case OnboardingMotif.storyScroll:
        // Petal mandala representing oral storytelling
        for (var i = 0; i < 12; i++) {
          canvas.save();
          canvas.translate(center.dx, center.dy);
          canvas.rotate(i * (math.pi / 6));
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(0, -radius * 0.62),
              width: 26,
              height: 52,
            ),
            i.isEven ? ringPaint : innerPaint,
          );
          canvas.restore();
        }
      case OnboardingMotif.heritageBridge:
        // Layered arches bridging past and future
        for (var i = 1; i <= 3; i++) {
          final r = radius * (0.45 + i * 0.17);
          canvas.drawArc(
            Rect.fromCircle(center: Offset(center.dx, center.dy + 20), radius: r),
            math.pi,
            math.pi,
            false,
            i == 2 ? ringPaint : innerPaint,
          );
        }
    }
  }

  @override
  bool shouldRepaint(covariant _CulturalMotifPainter oldDelegate) =>
      oldDelegate.motif != motif ||
      oldDelegate.primary != primary ||
      oldDelegate.accent != accent;
}

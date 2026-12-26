import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';

/// Custom cultural emblem for MarabuBridge combining a traditional
/// diamond-weave kolam motif with an arch bridge spanning generations.
class MarabuBridgeLogo extends StatelessWidget {
  const MarabuBridgeLogo({
    super.key,
    this.size = 44,
    this.showWordmark = true,
    this.showTagline = false,
  });

  final double size;
  final bool showWordmark;
  final bool showTagline;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.28),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.terracotta, AppTheme.indigoDye],
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.terracotta.withValues(alpha: 0.28),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: CustomPaint(
            painter: _LogoEmblemPainter(
              accentColor: AppTheme.turmericGold,
              strokeColor: Colors.white,
            ),
          ),
        ),
        if (showWordmark) ...[
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              RichText(
                text: TextSpan(
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: size * 0.44,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                  children: [
                    TextSpan(
                      text: 'Marabu',
                      style: TextStyle(
                        color: isDark
                            ? AppTheme.warmParchment
                            : AppTheme.indigoDye,
                      ),
                    ),
                    const TextSpan(
                      text: 'Bridge',
                      style: TextStyle(color: AppTheme.terracotta),
                    ),
                  ],
                ),
              ),
              if (showTagline)
                Text(
                  'Living Heritage • Artisan Craft',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    letterSpacing: 0.3,
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _LogoEmblemPainter extends CustomPainter {
  const _LogoEmblemPainter({
    required this.accentColor,
    required this.strokeColor,
  });

  final Color accentColor;
  final Color strokeColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w * 0.5, h * 0.5);

    // Subtle kolam diamond weave in the background
    final diamondPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.055
      ..strokeJoin = StrokeJoin.round;

    final diamond = Path()
      ..moveTo(center.dx, h * 0.16)
      ..lineTo(w * 0.82, center.dy)
      ..lineTo(center.dx, h * 0.84)
      ..lineTo(w * 0.18, center.dy)
      ..close();
    canvas.drawPath(diamond, diamondPaint);

    // Stylised arch bridge connecting two artisan pillars
    final bridgePaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.08
      ..strokeCap = StrokeCap.round;

    final archRect = Rect.fromLTWH(w * 0.22, h * 0.34, w * 0.56, h * 0.44);
    canvas.drawArc(archRect, math.pi, math.pi, false, bridgePaint);

    // Horizontal bridge deck
    canvas.drawLine(
      Offset(w * 0.18, h * 0.58),
      Offset(w * 0.82, h * 0.58),
      bridgePaint,
    );

    // Central heritage dot
    final dotPaint = Paint()..color = accentColor;
    canvas.drawCircle(Offset(center.dx, h * 0.38), w * 0.06, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _LogoEmblemPainter oldDelegate) =>
      oldDelegate.accentColor != accentColor ||
      oldDelegate.strokeColor != strokeColor;
}

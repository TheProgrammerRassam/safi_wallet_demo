import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// شعار «صافي» المستقل — حرف «ص» داخل شكل ماسي متدرج.
class SafiLogo extends StatelessWidget {
  final double size;
  final bool showWordmark;
  final bool onDark;

  const SafiLogo({
    super.key,
    this.size = 64,
    this.showWordmark = false,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final mark = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C5CE7), Color(0xFF3B2DB5)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(size * 0.3),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B2DB5).withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            'ص',
            style: TextStyle(
              color: Colors.white,
              fontSize: size * 0.52,
              fontWeight: FontWeight.w900,
              height: 1.05,
            ),
          ),
          Positioned(
            bottom: size * 0.16,
            left: size * 0.18,
            child: Container(
              width: size * 0.16,
              height: size * 0.16,
              decoration: const BoxDecoration(
                color: Color(0xFF2DD4BF),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );

    if (!showWordmark) return mark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'صافي',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: size * 0.44,
                  fontWeight: FontWeight.w900,
                  color: onDark ? Colors.white : AppTheme.textDark,
                  height: 1.1,
                ),
              ),
              Text(
                'محفظة رقمية تجريبية',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: size * 0.19,
                  color: onDark ? Colors.white70 : AppTheme.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// شارة توضيحية صريحة: نسخة تجريبية
class DemoPill extends StatelessWidget {
  final bool onDark;
  final String label;

  const DemoPill({
    super.key,
    this.onDark = false,
    this.label = 'تجريبي · DEMO',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: onDark
            ? Colors.white.withValues(alpha: 0.16)
            : const Color(0xFFFEF3C7),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(
          color: onDark
              ? Colors.white.withValues(alpha: 0.35)
              : const Color(0xFFF59E0B).withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.science_outlined,
            size: 13,
            color: onDark ? Colors.white : const Color(0xFFB45309),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: onDark ? Colors.white : const Color(0xFF92400E),
            ),
          ),
        ],
      ),
    );
  }
}

/// خلفية زخرفية ناعمة (دوائر وخطوط منحنية) بهوية صافي.
class SoftPatternBackground extends StatelessWidget {
  final Widget child;
  final bool dark;

  const SoftPatternBackground({
    super.key,
    required this.child,
    this.dark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _SoftPatternPainter(dark: dark),
          ),
        ),
        child,
      ],
    );
  }
}

class _SoftPatternPainter extends CustomPainter {
  final bool dark;
  _SoftPatternPainter({required this.dark});

  @override
  void paint(Canvas canvas, Size size) {
    final base = dark ? const Color(0xFF2B1D7A) : const Color(0xFFF1EEFF);
    final paint = Paint()
      ..shader = LinearGradient(
        colors: dark
            ? [const Color(0xFF21155F), const Color(0xFF3B2DB5)]
            : [const Color(0xFFF4F1FF), const Color(0xFFE8FBF7)],
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // دوائر كبيرة شفافة
    final circlePaint = Paint()
      ..color = (dark ? Colors.white : base).withValues(alpha: dark ? 0.06 : 0.5);
    canvas.drawCircle(Offset(size.width * 0.88, -20), size.width * 0.42, circlePaint);
    canvas.drawCircle(Offset(size.width * 0.05, size.height * 0.22), size.width * 0.28, circlePaint);

    // شبكة نقاط خفيفة
    final dotPaint = Paint()
      ..color = (dark ? Colors.white : const Color(0xFF5A45E0)).withValues(alpha: dark ? 0.10 : 0.13);
    const step = 22.0;
    for (double x = 8; x < size.width; x += step) {
      for (double y = 8; y < size.height * 0.55; y += step) {
        canvas.drawCircle(Offset(x, y), 1.3, dotPaint);
      }
    }

    // قوس زخرفي
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = (dark ? const Color(0xFF2DD4BF) : const Color(0xFF5A45E0)).withValues(alpha: 0.16);
    for (int i = 0; i < 3; i++) {
      final r = size.width * (0.34 + i * 0.08);
      canvas.drawArc(
        Rect.fromCircle(center: Offset(size.width * 0.92, size.height * 0.10), radius: r),
        math.pi * 0.55,
        math.pi * 0.9,
        false,
        arcPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SoftPatternPainter oldDelegate) => oldDelegate.dark != dark;
}

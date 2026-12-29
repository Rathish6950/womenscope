import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Distinctive WomenScope brand logo combining a lens/scope ring,
/// a subtle crescent arc, and an optional wordmark.
class WomenScopeLogo extends StatelessWidget {
  const WomenScopeLogo({
    super.key,
    this.size = 44,
    this.showWordmark = true,
    this.wordmarkColor,
  });

  final double size;
  final bool showWordmark;
  final Color? wordmarkColor;

  @override
  Widget build(BuildContext context) {
    final mark = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.22),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _WomenScopeMarkPainter(),
      ),
    );

    if (!showWordmark) return mark;

    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: AppSpacing.sm),
        RichText(
          text: TextSpan(
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              color: wordmarkColor ?? theme.colorScheme.onSurface,
            ),
            children: const [
              TextSpan(text: 'Women'),
              TextSpan(
                text: 'Scope',
                style: TextStyle(color: AppColors.primaryLight),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WomenScopeMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width * 0.29;
    final innerRadius = size.width * 0.11;

    final ringPaint = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.085
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, outerRadius, ringPaint);

    final corePaint = Paint()
      ..color = AppColors.lavenderSoft
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, innerRadius, corePaint);

    // Upper-right accent spark
    final sparkCenter = Offset(size.width * 0.72, size.height * 0.28);
    final sparkPaint = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(sparkCenter, size.width * 0.06, sparkPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

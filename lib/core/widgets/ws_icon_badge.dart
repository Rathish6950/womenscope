import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// Consistent lavender/purple rounded icon container.
class WsIconBadge extends StatelessWidget {
  const WsIconBadge({
    super.key,
    required this.icon,
    this.size = 44,
    this.iconSize = AppSpacing.iconMd,
    this.backgroundColor,
    this.iconColor,
  });

  final IconData icon;
  final double size;
  final double iconSize;
  final Color? backgroundColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? scheme.primaryContainer.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Icon(
        icon,
        size: iconSize,
        color: iconColor ?? scheme.primary,
      ),
    );
  }
}

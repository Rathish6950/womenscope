import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// Reusable premium card with subtle border and optional tap handler.
class WsCard extends StatelessWidget {
  const WsCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.onTap,
    this.gradient,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderRadius = BorderRadius.circular(AppSpacing.radiusLg);

    return Material(
      color: gradient == null ? theme.colorScheme.surface : Colors.transparent,
      borderRadius: borderRadius,
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          color: gradient == null ? theme.colorScheme.surface : null,
          borderRadius: borderRadius,
          border: Border.all(color: theme.colorScheme.outline),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}

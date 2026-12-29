import 'package:flutter/material.dart';

import '../responsive/responsive.dart';

/// Constrains content to a readable width on tablets and landscape screens,
/// while applying adaptive horizontal padding.
class WsResponsiveContainer extends StatelessWidget {
  const WsResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = Responsive.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: Responsive.contentPadding(context),
          child: child,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../utils/enums/spacing.dart' show Spacing;
import '../../../utils/responsive/responsive.dart';
import '../../../utils/responsive/responsive_config.dart' show ResponsiveConfig;


class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final ResponsiveConfig config;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final BoxBorder? border;
  final BoxShadow? boxShadow;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.config = const ResponsiveConfig(),
    this.backgroundColor,
    this.borderRadius,
    this.border,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final maxWidth = ResponsiveUtils.getMaxContentWidth(
          width: width,
          config: config,
        );

        return Center(
          child: Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: borderRadius,
              border: border,
              boxShadow: boxShadow != null ? [boxShadow!] : null,
            ),
            child: child,
          ),
        );
      },
    );
  }
}

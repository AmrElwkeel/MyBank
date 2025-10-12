import 'package:flutter/material.dart';

import '../../../utils/enums/spacing.dart' show Spacing;
import '../../../utils/responsive/responsive.dart';
import '../../../utils/responsive/responsive_config.dart' show ResponsiveConfig;

class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final ResponsiveConfig config;
  final Spacing? topSpacing;
  final Spacing? bottomSpacing;
  final Spacing? leftSpacing;
  final Spacing? rightSpacing;
  final Spacing? allSpacing;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.config = const ResponsiveConfig(),
    this.topSpacing,
    this.bottomSpacing,
    this.leftSpacing,
    this.rightSpacing,
    this.allSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final all = allSpacing != null
            ? ResponsiveUtils.getSpacing(
          spacing: allSpacing!,
          width: width,
          config: config,
        )
            : 0.0;

        final top = topSpacing != null
            ? ResponsiveUtils.getSpacing(
          spacing: topSpacing!,
          width: width,
          config: config,
        )
            : all;

        final bottom = bottomSpacing != null
            ? ResponsiveUtils.getSpacing(
          spacing: bottomSpacing!,
          width: width,
          config: config,
        )
            : all;

        final left = leftSpacing != null
            ? ResponsiveUtils.getSpacing(
          spacing: leftSpacing!,
          width: width,
          config: config,
        )
            : all;

        final right = rightSpacing != null
            ? ResponsiveUtils.getSpacing(
          spacing: rightSpacing!,
          width: width,
          config: config,
        )
            : all;

        return Padding(
          padding: EdgeInsets.fromLTRB(left, top, right, bottom),
          child: child,
        );
      },
    );
  }
}
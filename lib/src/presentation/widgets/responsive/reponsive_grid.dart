import 'package:flutter/material.dart';

import '../../../utils/enums/spacing.dart' show Spacing;
import '../../../utils/responsive/responsive.dart';
import '../../../utils/responsive/responsive_config.dart' show ResponsiveConfig;


class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final ResponsiveConfig config;
  final double spacing;

  const ResponsiveGrid({
    Key? key,
    required this.children,
    this.config = const ResponsiveConfig(),
    this.spacing = 16,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = ResponsiveUtils.getGridColumns(
          width: width,
          config: config,
        );

        return GridView.count(
          crossAxisCount: columns,
          mainAxisSpacing: spacing,
          crossAxisSpacing: spacing,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: children,
        );
      },
    );
  }
}
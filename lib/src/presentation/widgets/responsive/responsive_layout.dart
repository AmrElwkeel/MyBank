import 'package:flutter/material.dart';

import '../../../utils/enums/device_type.dart';
import '../../../utils/responsive/responsive.dart';
import '../../../utils/responsive/responsive_config.dart' show ResponsiveConfig;

class ResponsiveLayout extends StatelessWidget {
  final ResponsiveConfig config;
  final double gap;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final List<Widget> children;
  final bool expandChildren;

  const ResponsiveLayout({
    Key? key,
    this.config = const ResponsiveConfig(),
    this.gap = 16,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    required this.children,
    this.expandChildren = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final deviceType = ResponsiveUtils.getDeviceType(width, config);
        final isRowLayout = deviceType != DeviceType.mobile;

        if (isRowLayout) {
          return Row(
            mainAxisAlignment: mainAxisAlignment,
            crossAxisAlignment: crossAxisAlignment,
            children: _buildChildren(children, expandChildren),
          );
        } else {
          return Column(
            crossAxisAlignment: crossAxisAlignment,
            children: _buildChildren(children, false),
          );
        }
      },
    );
  }

  List<Widget> _buildChildren(List<Widget> children, bool expand) {
    return children.asMap().entries.map((entry) {
      final isLast = entry.key == children.length - 1;
      final child = entry.value;
      final spacing = EdgeInsets.only(
        right: isRowLayout && !isLast ? gap : 0,
        bottom: !isRowLayout && !isLast ? gap : 0,
      );

      final widget = Padding(
        padding: spacing,
        child: child,
      );

      return expand && isRowLayout ? Expanded(child: widget) : widget;
    }).toList();
  }

  bool get isRowLayout => ResponsiveUtils.getDeviceType(1.0, config) == DeviceType.web;
}

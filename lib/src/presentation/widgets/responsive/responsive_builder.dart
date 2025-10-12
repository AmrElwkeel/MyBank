import 'package:flutter/material.dart';

import '../../../utils/enums/device_type.dart';
import '../../../utils/responsive/responsive.dart';
import '../../../utils/responsive/responsive_config.dart';

class ResponsiveBuilder extends StatelessWidget {
  final ResponsiveConfig config;
  final Widget Function(
      BuildContext context,
      double width,
      DeviceType deviceType,
      ) builder;
  final Color? backgroundColor;

  const ResponsiveBuilder({
    Key? key,
    this.config = const ResponsiveConfig(),
    required this.builder,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final deviceType = ResponsiveUtils.getDeviceType(width, config);

        return Container(
          color: backgroundColor,
          child: builder(context, width, deviceType),
        );
      },
    );
  }
}

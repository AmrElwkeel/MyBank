import 'package:flutter/material.dart';

import '../../../utils/enums/font_size.dart';
import '../../../utils/enums/spacing.dart' show Spacing;
import '../../../utils/responsive/responsive.dart';
import '../../../utils/responsive/responsive_config.dart' show ResponsiveConfig;
import '../responsive/responsive_text.dart';



class ResponsiveAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final ResponsiveConfig config;
  final Color? backgroundColor;

  const ResponsiveAppBar({
    Key? key,
    required this.title,
    this.actions,
    this.leading,
    this.config = const ResponsiveConfig(),
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final fontSize = ResponsiveUtils.getFontSize(
          size: FontSize.lg,
          width: width,
          config: config,
        );

        return AppBar(
          title: ResponsiveText(
            title,
            fontSize: FontSize.lg,
            fontWeight: FontWeight.bold,
          ),
          leading: leading,
          actions: actions,
          backgroundColor: backgroundColor,
          elevation: 0,
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
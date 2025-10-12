import 'package:flutter/material.dart';
import 'package:my_bank/src/presentation/widgets/responsive/responsive_container.dart';
import 'package:my_bank/src/presentation/widgets/responsive/responsive_padding.dart';

import '../../../utils/enums/device_type.dart';
import '../../../utils/enums/spacing.dart';
import '../../../utils/responsive/responsive.dart';
import '../../../utils/responsive/responsive_config.dart' show ResponsiveConfig;
import '../app_bar/responsive_appbar.dart';

class ResponsivePageScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final ResponsiveConfig config;
  final Color? backgroundColor;
  final bool showAppBar;
  final bool centerBody;
  final VoidCallback? onBackPressed;

  const ResponsivePageScaffold({
    Key? key,
    required this.title,
    required this.body,
    this.actions,
    this.floatingActionButton,
    this.config = const ResponsiveConfig(),
    this.backgroundColor,
    this.showAppBar = true,
    this.centerBody = false,
    this.onBackPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final deviceType = ResponsiveUtils.getDeviceType(width, config);
        final padding = ResponsiveUtils.getPadding(width: width, config: config);

        return Scaffold(
          backgroundColor: backgroundColor,
          appBar: showAppBar
              ? ResponsiveAppBar(
            title: title,
            actions: actions,
            leading: Navigator.canPop(context)
                ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: onBackPressed ?? () => Navigator.pop(context),
            )
                : null,
            config: config,
          )
              : null,
          body: SafeArea(
            child: SingleChildScrollView(
              child: ResponsivePadding(
                allSpacing: Spacing.md,
                config: config,
                child: centerBody
                    ? ResponsiveContainer(
                  config: config,
                  child: body,
                )
                    : body,
              ),
            ),
          ),
          floatingActionButton: floatingActionButton,
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:my_bank/src/utils/responsive/responsive_config.dart';

import '../enums/device_type.dart';
import '../enums/font_size.dart';
import '../enums/spacing.dart';

class ResponsiveUtils {
  const ResponsiveUtils._();

  /// Determine device type based on width
  static DeviceType getDeviceType(double width, ResponsiveConfig config) {
    if (width < config.mobileBreakpoint) return DeviceType.mobile;
    if (width < config.tabletBreakpoint) return DeviceType.tablet;
    if (width < config.webBreakpoint) return DeviceType.tablet;
    return DeviceType.web;
  }

  /// Return responsive value based on device type
  static T responsiveValue<T>({
    required double width,
    required T mobile,
    required T tablet,
    required T web,
    required ResponsiveConfig config,
  }) {
    final deviceType = getDeviceType(width, config);
    return switch (deviceType) {
      DeviceType.mobile => mobile,
      DeviceType.tablet => tablet,
      DeviceType.web => web,
    };
  }

  /// Get responsive font size from enum
  static double getFontSize({
    required FontSize size,
    required double width,
    required ResponsiveConfig config,
  }) {
    final baseSizes = {
      FontSize.xs: 10.0,
      FontSize.sm: 12.0,
      FontSize.md: 14.0,
      FontSize.lg: 16.0,
      FontSize.xl: 18.0,
      FontSize.xxl: 24.0,
    };

    final baseSize = baseSizes[size] ?? 16.0;
    final scaleFactor = _calculateScaleFactor(width, config);
    return baseSize * scaleFactor;
  }

  /// Get responsive spacing value from enum
  static double getSpacing({
    required Spacing spacing,
    required double width,
    required ResponsiveConfig config,
  }) {
    final baseSpacings = {
      Spacing.xs: 4.0,
      Spacing.sm: 8.0,
      Spacing.md: 16.0,
      Spacing.lg: 24.0,
      Spacing.xl: 32.0,
      Spacing.xxl: 48.0,
    };

    final baseSpacing = baseSpacings[spacing] ?? 16.0;
    final scaleFactor = _calculateScaleFactor(width, config);
    return baseSpacing * scaleFactor;
  }

  /// Calculate responsive scale factor
  static double _calculateScaleFactor(
      double width,
      ResponsiveConfig config,
      ) {
    final maxWidth = config.webBreakpoint;
    final minWidth = config.mobileBreakpoint;
    final scaleFactor = (width - minWidth) / (maxWidth - minWidth);
    return scaleFactor.clamp(config.minScaleFactor, config.maxScaleFactor);
  }

  /// Get responsive padding
  static EdgeInsets getPadding({
    required double width,
    required ResponsiveConfig config,
  }) {
    final spacing = getSpacing(
      spacing: Spacing.md,
      width: width,
      config: config,
    );

    return switch (getDeviceType(width, config)) {
      DeviceType.mobile => EdgeInsets.all(spacing),
      DeviceType.tablet => EdgeInsets.all(spacing * 1.5),
      DeviceType.web => EdgeInsets.all(spacing * 2),
    };
  }

  /// Get responsive width for content
  static double getMaxContentWidth({
    required double width,
    required ResponsiveConfig config,
  }) {
    return switch (getDeviceType(width, config)) {
      DeviceType.mobile => width * 0.9,
      DeviceType.tablet => width * 0.85,
      DeviceType.web => 1200,
    };
  }

  /// Get responsive grid columns
  static int getGridColumns({
    required double width,
    required ResponsiveConfig config,
  }) {
    return switch (getDeviceType(width, config)) {
      DeviceType.mobile => 1,
      DeviceType.tablet => 2,
      DeviceType.web => 3,
    };
  }
}

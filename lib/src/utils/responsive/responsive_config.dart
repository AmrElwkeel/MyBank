import 'package:flutter/material.dart';
import 'dart:ui' as ui;



@immutable
class ResponsiveConfig {
  final double mobileBreakpoint;
  final double tabletBreakpoint;
  final double webBreakpoint;
  final double baseFontSize;
  final double minScaleFactor;
  final double maxScaleFactor;

  const ResponsiveConfig({
    this.mobileBreakpoint = 480,
    this.tabletBreakpoint = 768,
    this.webBreakpoint = 1024,
    this.baseFontSize = 16,
    this.minScaleFactor = 0.8,
    this.maxScaleFactor = 1.2,
  })  : assert(mobileBreakpoint < tabletBreakpoint,
  'Mobile breakpoint must be less than tablet breakpoint'),
        assert(tabletBreakpoint < webBreakpoint,
        'Tablet breakpoint must be less than web breakpoint');
}
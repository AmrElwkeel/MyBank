import 'package:flutter/material.dart';

import '../../../utils/enums/font_size.dart' show FontSize;
import '../../../utils/responsive/responsive.dart';
import '../../../utils/responsive/responsive_config.dart' show ResponsiveConfig;

class ResponsiveText extends StatelessWidget {
  final String text;
  final FontSize fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final TextAlign textAlign;
  final TextStyle? baseStyle;
  final ResponsiveConfig config;
  final int? maxLines;
  final TextOverflow overflow;

  const ResponsiveText(
      this.text, {
        super.key,
        this.fontSize = FontSize.md,
        this.fontWeight = FontWeight.normal,
        this.color,
        this.textAlign = TextAlign.left,
        this.baseStyle,
        this.config = const ResponsiveConfig(),
        this.maxLines,
        this.overflow = TextOverflow.ellipsis,
      });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final size = ResponsiveUtils.getFontSize(
          size: fontSize,
          width: width,
          config: config,
        );

        return Text(
          text,
          textAlign: textAlign,
          maxLines: maxLines,
          overflow: overflow,
          style: (baseStyle ?? const TextStyle()).copyWith(
            fontSize: size,
            fontWeight: fontWeight,
            color: color,
          ),
        );
      },
    );
  }
}
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../themes/colors/colors.dart';

class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.blur = 10.0,
    this.opacity = 0.1,
    this.borderWidth = 1.0,
    this.width,
    this.height,
    this.enableBlur = false,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadiusGeometry? borderRadius;
  final double blur;
  final double opacity;
  final double borderWidth;
  final double? width;
  final double? height;
  final bool enableBlur;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final glassBackground = isDark
        ? DarkColors.glassBackgroundDark
        : LightColors.glassBackgroundLight;
    final glassBorder = isDark
        ? DarkColors.glassBorderDark
        : LightColors.glassBorderLight;
    final glassShadow = isDark
        ? DarkColors.glassShadowDark
        : LightColors.glassShadowLight;

    final radius = borderRadius ?? BorderRadius.circular(20.r);

    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: glassBackground.withOpacity(opacity.clamp(0.08, 1.0)),
        borderRadius: radius,
        border: Border.all(
          color: glassBorder,
          width: borderWidth,
        ),
      ),
      child: child,
    );

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: glassShadow,
            blurRadius: 20,
            spreadRadius: 0,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: enableBlur && blur > 0
            ? BackdropFilter(
                filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
                child: content,
              )
            : content,
      ),
    );
  }
}

import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double? bevel;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final bool showBorder;
  final Color? color;

  const GlassCard({
    super.key,
    required this.child,
    this.bevel,
    this.padding,
    this.width,
    this.height,
    this.showBorder = true,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final double cutSize = bevel ?? 32.0;

    return ClipPath(
      clipper: SamuraiMaskClipper(cutSize: cutSize),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppTheme.blurSigma,
          sigmaY: AppTheme.blurSigma,
        ),
        child: Container(
          width: width,
          height: height,
          padding: padding ?? const EdgeInsets.all(16.0),
          decoration: AppTheme.glassDecoration(
            color: color,
            radius: cutSize,
            showBorder: showBorder,
          ),
          child: child,
        ),
      ),
    );
  }
}

class SamuraiMaskClipper extends CustomClipper<Path> {
  final double cutSize;
  SamuraiMaskClipper({this.cutSize = 32.0});

  @override
  Path getClip(Size size) {
    Path path = Path();
    // Start from top-left (the cut)
    path.moveTo(cutSize, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height - cutSize); // Bottom-right cut
    path.lineTo(size.width - cutSize, size.height);
    path.lineTo(0, size.height);
    path.lineTo(0, cutSize);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(SamuraiMaskClipper oldClipper) => oldClipper.cutSize != cutSize;
}

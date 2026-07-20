import 'package:flutter/material.dart';
import 'dart:ui';

/// 🪟 Glassmorphism Card Widget
/// Islamic Luxury Design with backdrop blur
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? borderRadius;
  final double? blurSigma;
  final Color? backgroundColor;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final VoidCallback? onTap;
  final double? width;
  final double? height;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.blurSigma,
    this.backgroundColor,
    this.border,
    this.boxShadow,
    this.onTap,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = borderRadius ?? 24.0;
    final sigma = blurSigma ?? 20.0;

    Widget content = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: Container(
          width: width,
          height: height,
          padding: padding ?? const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: backgroundColor ?? _getDefaultColor(isDark),
            borderRadius: BorderRadius.circular(radius),
            border: border ?? _getDefaultBorder(isDark),
            boxShadow: boxShadow ?? _getDefaultShadow(isDark),
          ),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      content = InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: content,
      );
    }

    return content;
  }

  Color _getDefaultColor(bool isDark) {
    return isDark
        ? const Color(0xFF161B22).withOpacity(0.6)
        : Colors.white.withOpacity(0.7);
  }

  Border _getDefaultBorder(bool isDark) {
    return Border.all(
      color: isDark
          ? Colors.white.withOpacity(0.08)
          : Colors.black.withOpacity(0.05),
      width: 1,
    );
  }

  List<BoxShadow> _getDefaultShadow(bool isDark) {
    return [
      BoxShadow(
        color: isDark
            ? Colors.black.withOpacity(0.3)
            : Colors.black.withOpacity(0.08),
        blurRadius: 32,
        offset: const Offset(0, 8),
      ),
    ];
  }
}

/// 🪟 Glassmorphism Container (without clip)
class GlassContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? borderRadius;
  final double? blurSigma;
  final Color? backgroundColor;
  final Border? border;

  const GlassContainer({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.blurSigma,
    this.backgroundColor,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = borderRadius ?? 24.0;
    final sigma = blurSigma ?? 20.0;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
      child: Container(
        padding: padding ?? const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: backgroundColor ?? _getDefaultColor(isDark),
          borderRadius: BorderRadius.circular(radius),
          border: border ?? _getDefaultBorder(isDark),
        ),
        child: child,
      ),
    );
  }

  Color _getDefaultColor(bool isDark) {
    return isDark
        ? const Color(0xFF161B22).withOpacity(0.6)
        : Colors.white.withOpacity(0.7);
  }

  Border _getDefaultBorder(bool isDark) {
    return Border.all(
      color: isDark
          ? Colors.white.withOpacity(0.08)
          : Colors.black.withOpacity(0.05),
      width: 1,
    );
  }
}

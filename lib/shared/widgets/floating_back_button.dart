import 'package:flutter/material.dart';
import 'glass_card.dart';

/// ⬅️ Floating Back Button
/// Appears on all screens for easy navigation
class FloatingBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final double? bottom;
  final double? left;
  final double? right;
  final double? size;

  const FloatingBackButton({
    super.key,
    this.onPressed,
    this.bottom,
    this.left,
    this.right,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Positioned(
      bottom: bottom ?? 24,
      left: left ?? 24,
      right: right,
      child: GlassCard(
        padding: const EdgeInsets.all(8),
        borderRadius: 16,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onPressed ?? () => Navigator.of(context).pop(),
            child: Container(
              padding: const EdgeInsets.all(8),
              child: Icon(
                Icons.arrow_forward_ios, // RTL: forward for Arabic
                color: isDark 
                    ? const Color(0xFFD4AF37) 
                    : const Color(0xFFD4AF37),
                size: size ?? 20,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

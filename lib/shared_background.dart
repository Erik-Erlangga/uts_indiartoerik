import 'package:flutter/material.dart';
import 'app_colors.dart';

/// A simple reusable background that provides a soft gradient and
/// optional padding. Wrap page `Scaffold` with this and set
/// `Scaffold.backgroundColor = Colors.transparent` to let the
/// background show through.
class AppBackground extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;

  const AppBackground({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.background,
            AppColors.panel,
          ],
        ),
        // subtle neon radial glow at top-left
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha((0.08 * 255).round()),
            blurRadius: 80,
            spreadRadius: 8,
            offset: const Offset(-40, -40),
          ),
        ],
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: child,
      ),
    );
  }
}

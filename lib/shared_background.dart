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
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primary.withOpacity(0.08),
            AppColors.white,
          ],
        ),
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: child,
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

class FrameIcon extends StatelessWidget {
  const FrameIcon(this.name, {super.key, required this.color, this.size = 24});

  final String name;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          name,
          textAlign: TextAlign.center,
          style: AppTextStyles.icon(color, size),
        ),
      ),
    );
  }
}

class FrameIconButton extends StatelessWidget {
  const FrameIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color = AppColors.primary,
    this.backgroundColor,
  });

  final String icon;
  final VoidCallback? onPressed;
  final Color color;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? Colors.transparent,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(999),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Center(child: FrameIcon(icon, color: color)),
        ),
      ),
    );
  }
}

class FrameIconBadge extends StatelessWidget {
  const FrameIconBadge({super.key, required this.icon, this.compact = false});

  final String icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 40.0 : 48.0;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Center(
        child: FrameIcon(icon, color: AppColors.primaryAlt, size: 24),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../routes/route_paths.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import 'frame_icon.dart';
import 'navigation_helpers.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    required this.showBack,
    required this.showMic,
    required this.showProfile,
    this.subtitle,
    this.icon,
    this.fallbackRoute,
    this.trailingLabel,
    this.onTrailingPressed,
  });

  final String title;
  final String? subtitle;
  final String? icon;
  final bool showBack;
  final bool showMic;
  final bool showProfile;
  final String? fallbackRoute;
  final String? trailingLabel;
  final VoidCallback? onTrailingPressed;

  @override
  Widget build(BuildContext context) {
    final leading = showBack
        ? FrameIconButton(
            icon: 'arrow_back',
            color: AppColors.primaryBright,
            onPressed: () => navigateBack(context, fallbackRoute),
          )
        : icon == null
        ? const SizedBox(width: 40, height: 40)
        : FrameIconBadge(icon: icon!, compact: true);

    return Container(
      width: double.infinity,
      color: AppColors.topBar,
      padding: const EdgeInsets.only(top: 24, left: 24, right: 24, bottom: 12),
      child: Row(
        children: [
          leading,
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.textHeading,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ],
            ),
          ),
          if (trailingLabel != null)
            TextButton(
              onPressed: onTrailingPressed,
              child: Text(
                trailingLabel!,
                style: AppTextStyles.titleSmall.copyWith(
                  color: AppColors.primary,
                ),
              ),
            )
          else if (showProfile)
            FrameIconButton(
              icon: 'person',
              backgroundColor: AppColors.primarySoft,
              color: AppColors.primaryAlt,
              onPressed: () => pushRoute(context, RoutePaths.profile),
            )
          else if (showMic)
            FrameIconButton(
              icon: 'mic',
              color: AppColors.primaryBright,
              onPressed: () {},
            )
          else
            const SizedBox(width: 40, height: 40),
        ],
      ),
    );
  }
}

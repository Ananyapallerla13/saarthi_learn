import 'package:flutter/material.dart';

import '../../routes/route_paths.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_dimensions.dart';
import '../../theme/app_text_styles.dart';
import 'app_section.dart';
import 'frame_icon.dart';
import 'navigation_helpers.dart';

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({super.key, required this.activeSection});

  final AppSection activeSection;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimensions.bottomNavHeight,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Color(0x07000000),
            blurRadius: 4,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Row(
            children: [
              _NavItem(
                section: AppSection.home,
                activeSection: activeSection,
                route: RoutePaths.home,
                icon: 'home',
                label: 'Home',
              ),
              _NavItem(
                section: AppSection.learn,
                activeSection: activeSection,
                route: RoutePaths.learn,
                icon: 'school',
                label: 'Learn',
              ),
              _NavItem(
                section: AppSection.practice,
                activeSection: activeSection,
                route: RoutePaths.practiceOverview,
                icon: 'edit_note',
                label: 'Practice',
              ),
              _NavItem(
                section: AppSection.help,
                activeSection: activeSection,
                route: RoutePaths.help,
                icon: 'help',
                label: 'Help',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.section,
    required this.activeSection,
    required this.route,
    required this.icon,
    required this.label,
  });

  final AppSection section;
  final AppSection activeSection;
  final String route;
  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final active = section == activeSection;
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: active ? null : () => replaceRoute(context, route),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (active)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primarySofter,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: FrameIcon(
                      icon,
                      color: AppColors.primaryBright,
                      size: 24,
                    ),
                  )
                else
                  FrameIcon(icon, color: AppColors.navMuted, size: 24),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: AppTextStyles.nav.copyWith(
                    color: active
                        ? AppColors.primaryBright
                        : AppColors.navMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

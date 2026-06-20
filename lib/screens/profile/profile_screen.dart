part of '../saarthi_screens.dart';

class ProfileResponsiveScreen extends StatelessWidget {
  const ProfileResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ResponsiveScaffold(
      title: 'Profile',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.home,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: EdgeInsets.zero,
            clip: true,
            child: Column(
              children: [
                Container(
                  height: 96,
                  width: double.infinity,
                  color: AppColors.primarySofter,
                  alignment: Alignment.bottomCenter,
                  child: Transform.translate(
                    offset: const Offset(0, 36),
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      padding: const EdgeInsets.all(4),
                      child: ClipOval(
                        child: Image.asset(
                          AppAssets.profileAvatar,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                const VerticalGap(48),
                Text('Priya Sharma', style: AppTextStyles.titleLarge),
                const VerticalGap(12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    StatusPill(
                      label: state.selectedLanguage,
                      icon: 'language',
                      backgroundColor: AppColors.primarySofter,
                      color: AppColors.primaryAlt,
                    ),
                    StatusPill(
                      label: 'Ravi Kumar connected',
                      icon: 'fiber_manual_record',
                      backgroundColor: AppColors.mutedSurface,
                      color: AppColors.text,
                    ),
                  ],
                ),
                const VerticalGap(28),
              ],
            ),
          ),
          const VerticalGap(24),
          Text('Learning Progress', style: AppTextStyles.titleSmall),
          const VerticalGap(16),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 170,
            maxColumns: 3,
            children: [
              _ProgressMetric(
                title: 'Lessons',
                value: '${state.lessonProgress}',
                label: 'Completed',
              ),
              const _ProgressMetric(
                title: 'Practice',
                value: '2',
                label: 'Sessions done',
              ),
            ],
          ),
          const VerticalGap(16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const AppIcon('trending_up', color: AppColors.primary),
                    const SizedBox(width: 12),
                    Text('Confidence', style: AppTextStyles.titleSmall),
                    const Spacer(),
                    const StatusPill(
                      label: 'Growing',
                      backgroundColor: AppColors.primarySoft,
                      color: AppColors.primaryAlt,
                    ),
                  ],
                ),
                const VerticalGap(16),
                const ProgressBar(value: 0.72, height: 8),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _CardHeading(icon: 'workspace_premium', title: 'Badges Earned'),
                VerticalGap(16),
                _BadgeRow(icon: 'star', label: 'First lesson'),
                _BadgeRow(icon: 'shield', label: 'Safe practice'),
                _BadgeRow(icon: 'bolt', label: 'Quick learner'),
              ],
            ),
          ),
          const VerticalGap(24),
          Text('Learning Preferences', style: AppTextStyles.titleSmall),
          const VerticalGap(16),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsRow(
                  label: 'Daily goal',
                  onTap: () => pushRoute(context, RoutePaths.language),
                ),
                _SettingsRow(
                  label: 'Reminder settings',
                  trailing: Switch(
                    value: state.notificationsEnabled,
                    activeThumbColor: AppColors.primary,
                    onChanged: (_) => state.toggleNotifications(),
                  ),
                ),
                const _SettingsRow(label: 'Resume behavior'),
              ],
            ),
          ),
          const VerticalGap(24),
          Text('Support & Account', style: AppTextStyles.titleSmall),
          const VerticalGap(16),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsRow(
                  label: 'Help & Support',
                  onTap: () => pushRoute(context, RoutePaths.help),
                ),
                const _SettingsRow(label: 'About'),
                const _SettingsRow(label: 'Privacy Policy'),
                const _SettingsRow(
                  label: 'Logout',
                  leading: AppIcon('logout', color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

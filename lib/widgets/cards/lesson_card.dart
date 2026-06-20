part of '../../screens/saarthi_screens.dart';

class _ContinueLessonCard extends StatelessWidget {
  const _ContinueLessonCard({
    required this.title,
    required this.label,
    required this.onPressed,
    this.asset,
    this.labelIcon,
    this.imageHeight = 112,
    this.progressLabel = 'Progress',
  });

  final String title;
  final String label;
  final VoidCallback onPressed;
  final String? asset;
  final String? labelIcon;
  final double imageHeight;
  final String progressLabel;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              if (labelIcon != null) ...[
                AppIcon(labelIcon!, color: AppColors.primary, size: 16),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.label,
                ),
              ),
            ],
          ),
          const VerticalGap(16),
          AppIllustration(
            height: imageHeight,
            icon: 'play_lesson',
            asset: asset,
            radius: 18,
          ),
          const VerticalGap(16),
          Text(title, style: AppTextStyles.titleMedium),
          const VerticalGap(16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(progressLabel, style: AppTextStyles.bodyMedium),
              Text('60%', style: AppTextStyles.bodyMedium),
            ],
          ),
          const VerticalGap(8),
          const ProgressBar(value: 0.6, height: 8),
          const VerticalGap(24),
          AppButton(label: 'Resume', icon: 'play_arrow', onPressed: onPressed),
        ],
      ),
    );
  }
}

class _TodayGoalCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle("Today's Goal"),
        const VerticalGap(16),
        AppCard(
          child: Row(
            children: [
              const AppIconBadge(
                icon: 'task_alt',
                backgroundColor: AppColors.mutedSurface,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '1 of 1 practice task',
                      style: AppTextStyles.titleMedium,
                    ),
                    const VerticalGap(4),
                    Row(
                      children: [
                        const AppIcon(
                          'sentiment_satisfied',
                          color: AppColors.success,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            'Great work today!',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.success,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LessonPromoCard extends StatelessWidget {
  const _LessonPromoCard({
    required this.title,
    required this.description,
    required this.tag,
    required this.minutes,
    required this.onTap,
    this.asset,
  });

  final String title;
  final String description;
  final String tag;
  final String minutes;
  final VoidCallback onTap;
  final String? asset;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      clip: true,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIllustration(
            height: 192,
            icon: 'account_balance_wallet',
            asset: asset,
            radius: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    StatusPill(label: tag),
                    StatusPill(label: minutes, icon: 'schedule'),
                  ],
                ),
                const VerticalGap(12),
                Text(title, style: AppTextStyles.titleMedium),
                const VerticalGap(8),
                Text(description, style: AppTextStyles.bodyLarge),
                const VerticalGap(16),
                AppButton(
                  label: 'Start',
                  variant: AppButtonVariant.secondary,
                  onPressed: onTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonListCard extends StatelessWidget {
  const _LessonListCard({
    required this.title,
    required this.subtitle,
    required this.status,
    required this.minutes,
    required this.onTap,
    this.asset,
  });

  final String title;
  final String subtitle;
  final String status;
  final String minutes;
  final VoidCallback onTap;
  final String? asset;

  @override
  Widget build(BuildContext context) {
    final done = status == 'Completed';
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 220,
                child: AppIllustration(
                  height: 110,
                  icon: 'payments',
                  asset: asset,
                  radius: 12,
                ),
              ),
              const Spacer(),
              const AppIcon(
                'chevron_right',
                color: Color(0xFFD1C1D7),
                size: 32,
              ),
            ],
          ),
          const VerticalGap(16),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.titleSmall,
          ),
          const VerticalGap(4),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodyMedium,
          ),
          const VerticalGap(12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              StatusPill(
                label: status,
                backgroundColor: done
                    ? AppColors.primarySoft
                    : AppColors.border,
                color: done ? AppColors.primaryAlt : AppColors.textSubtle,
              ),
              StatusPill(label: minutes, icon: 'schedule'),
              const StatusPill(label: '', icon: 'cloud_off'),
            ],
          ),
        ],
      ),
    );
  }
}

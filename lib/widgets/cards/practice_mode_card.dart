part of '../../screens/saarthi_screens.dart';

class _PracticeModeCard extends StatelessWidget {
  const _PracticeModeCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.button,
    required this.onTap,
    this.primary = false,
  });

  final String icon;
  final String title;
  final String body;
  final String button;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconBadge(
            icon: icon,
            backgroundColor: primary
                ? AppColors.primary.withValues(alpha: 0.10)
                : AppColors.mutedSurface,
            color: primary ? AppColors.primary : AppColors.textMuted,
            size: 56,
            iconSize: 36,
          ),
          const VerticalGap(16),
          Text(title, style: AppTextStyles.titleMedium),
          const VerticalGap(8),
          Text(body, style: AppTextStyles.bodyLarge),
          const VerticalGap(20),
          AppButton(
            label: button,
            icon: primary ? 'arrow_forward' : null,
            variant: primary
                ? AppButtonVariant.primary
                : AppButtonVariant.ghost,
            onPressed: onTap,
          ),
        ],
      ),
    );
  }
}

part of '../../screens/saarthi_screens.dart';

class _PhoneMockCard extends StatelessWidget {
  const _PhoneMockCard({this.innerOnly = false});

  final bool innerOnly;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      width: double.infinity,
      color: AppColors.softSurface,
      padding: const EdgeInsets.fromLTRB(40, 28, 40, 28),
      child: Column(
        children: [
          Row(
            children: [
              const AppIconBadge(
                icon: 'person',
                backgroundColor: AppColors.mutedSurface,
                color: AppColors.textMuted,
                compact: true,
              ),
              const Spacer(),
              Container(
                width: 96,
                height: 16,
                decoration: BoxDecoration(
                  color: AppColors.disabledSurface,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ],
          ),
          const VerticalGap(44),
          Text(
            '₹ 0',
            style: AppTextStyles.titleHero.copyWith(
              color: AppColors.text.withValues(alpha: 0.20),
              fontSize: 42,
            ),
          ),
          const VerticalGap(8),
          Container(
            width: 72,
            height: 6,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          const VerticalGap(36),
          AppCard(
            color: AppColors.primarySofter,
            radius: 12,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Center(
              child: Text(
                'Add Note',
                style: AppTextStyles.titleSmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );

    if (innerOnly) {
      return content;
    }

    return AppCard(color: AppColors.softSurface, child: content);
  }
}

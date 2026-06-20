part of '../../screens/saarthi_screens.dart';

class _WarningBanner extends StatelessWidget {
  const _WarningBanner({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.warningSoft,
      border: const BorderSide(color: AppColors.warningBorder),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppIcon('security', color: AppColors.warning),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.label.copyWith(
                    color: AppColors.warningText,
                  ),
                ),
                const VerticalGap(8),
                Text(
                  body,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: const Color(0xFF92400E),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

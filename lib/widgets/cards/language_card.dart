part of '../../screens/saarthi_screens.dart';

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.title,
    required this.nativeTitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String nativeTitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      color: selected ? AppColors.primaryTint : AppColors.surface,
      border: selected
          ? const BorderSide(color: AppColors.primary, width: 1)
          : null,
      padding: const EdgeInsets.only(left: 24, right: 16, top: 18, bottom: 18),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (selected) ...[
                  Text(title, style: AppTextStyles.bodyMedium),
                  const SizedBox(height: 2),
                  Text(nativeTitle, style: AppTextStyles.titleLarge),
                ] else ...[
                  Text(nativeTitle, style: AppTextStyles.titleLarge),
                  const SizedBox(height: 2),
                  Text(title, style: AppTextStyles.bodyMedium),
                ],
              ],
            ),
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: selected ? AppColors.surface : AppColors.border,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Center(
              child: AppIcon(
                'volume_up',
                color: selected ? AppColors.primaryAlt : AppColors.textSubtle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

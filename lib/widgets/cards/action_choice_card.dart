part of '../../screens/saarthi_screens.dart';

class _ActionChoiceCard extends StatelessWidget {
  const _ActionChoiceCard({
    required this.icon,
    required this.title,
    this.onTap,
  });

  final String icon;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          AppIconBadge(
            icon: icon,
            backgroundColor: AppColors.mutedSurface,
            color: AppColors.primary,
            compact: true,
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(title, style: AppTextStyles.titleSmall)),
        ],
      ),
    );
  }
}

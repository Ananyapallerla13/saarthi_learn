part of '../../screens/saarthi_screens.dart';

class _RecentTaskCard extends StatelessWidget {
  const _RecentTaskCard({
    required this.tag,
    required this.title,
    required this.date,
    required this.icon,
    required this.onTap,
  });

  final String tag;
  final String title;
  final String date;
  final String icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          AppIconBadge(icon: icon, backgroundColor: AppColors.mutedSurface),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tag, style: AppTextStyles.label),
                const VerticalGap(4),
                Text(title, style: AppTextStyles.titleSmall),
                Text(date, style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          const AppIcon('open_in_new', color: AppColors.primary),
        ],
      ),
    );
  }
}

part of '../../screens/saarthi_screens.dart';

class _InfoFeatureCard extends StatelessWidget {
  const _InfoFeatureCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final String icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconBadge(icon: icon, backgroundColor: AppColors.mutedSurface),
          const VerticalGap(16),
          Text(title, style: AppTextStyles.titleSmall),
          const VerticalGap(8),
          Text(body, style: AppTextStyles.bodyLarge),
        ],
      ),
    );
  }
}

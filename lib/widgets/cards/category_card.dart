part of '../../screens/saarthi_screens.dart';

class _CategoryCard extends StatelessWidget {
  const _CategoryCard(
    this.title,
    this.subtitle,
    this.icon,
    this.onTap, {
    this.asset,
  });

  final String title;
  final String subtitle;
  final String icon;
  final VoidCallback onTap;
  final String? asset;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 64,
            height: 64,
            child: asset == null
                ? AppIconBadge(
                    icon: icon,
                    backgroundColor: AppColors.mutedSurface,
                    color: AppColors.primary,
                    size: 64,
                  )
                : AppIllustration(
                    height: 64,
                    icon: icon,
                    asset: asset,
                    fit: BoxFit.contain,
                    radius: 18,
                  ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleSmall,
                ),
                const VerticalGap(2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),
          const AppIcon('chevron_right', color: Color(0xFFD1C1D7), size: 32),
        ],
      ),
    );
  }
}

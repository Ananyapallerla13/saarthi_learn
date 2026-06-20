part of '../../screens/saarthi_screens.dart';

class _HelpActionCard extends StatelessWidget {
  const _HelpActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.button,
    required this.onTap,
    this.primary = false,
    this.warning = false,
  });

  final String icon;
  final String title;
  final String subtitle;
  final String button;
  final VoidCallback onTap;
  final bool primary;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconBadge(
            icon: icon,
            backgroundColor: warning
                ? const Color(0xFFFFDEAC)
                : primary
                ? const Color(0x4CD89FFF)
                : AppColors.mutedSurface,
            color: warning ? const Color(0xFF281900) : AppColors.primaryBright,
          ),
          const VerticalGap(16),
          Text(title, style: AppTextStyles.titleLarge.copyWith(fontSize: 22)),
          const VerticalGap(8),
          Text(subtitle, style: AppTextStyles.bodyLarge),
          const VerticalGap(16),
          primary
              ? AppButton(label: button, onPressed: onTap)
              : Text(
                  button,
                  style: AppTextStyles.titleSmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
        ],
      ),
    );
  }
}

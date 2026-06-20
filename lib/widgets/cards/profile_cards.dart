part of '../../screens/saarthi_screens.dart';

class _BadgeRow extends StatelessWidget {
  const _BadgeRow({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          AppIcon(icon, color: AppColors.primaryBright),
          const SizedBox(width: 12),
          Text(label, style: AppTextStyles.bodyLarge),
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.label,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final String label;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Row(
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 12)],
              Expanded(child: Text(label, style: AppTextStyles.bodyLarge)),
              trailing ??
                  const AppIcon(
                    'chevron_right',
                    color: AppColors.textMuted,
                    size: 28,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

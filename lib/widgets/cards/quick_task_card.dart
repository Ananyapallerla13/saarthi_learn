part of '../../screens/saarthi_screens.dart';

class _QuickTaskCard extends StatelessWidget {
  const _QuickTaskCard({required this.title, required this.onTap, this.asset});

  final String title;
  final VoidCallback onTap;
  final String? asset;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          AppIllustration(
            height: 56,
            icon: 'task_alt',
            asset: asset,
            radius: 14,
          ),
          const VerticalGap(10),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTextStyles.titleSmall.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

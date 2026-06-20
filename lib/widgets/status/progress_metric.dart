part of '../../screens/saarthi_screens.dart';

class _ProgressMetric extends StatelessWidget {
  const _ProgressMetric({
    required this.title,
    required this.value,
    required this.label,
  });

  final String title;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.bodyMedium),
          const VerticalGap(8),
          Text(value, style: AppTextStyles.titleLarge),
          const VerticalGap(4),
          Text(label, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }
}

class _StatBlock extends StatelessWidget {
  const _StatBlock({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: AppTextStyles.titleLarge.copyWith(fontSize: 30)),
        Text(label, style: AppTextStyles.bodyMedium),
      ],
    );
  }
}

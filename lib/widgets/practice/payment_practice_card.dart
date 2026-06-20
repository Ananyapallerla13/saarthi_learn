part of '../../screens/saarthi_screens.dart';

class _PaymentPracticeCard extends StatelessWidget {
  const _PaymentPracticeCard({required this.onRiskTap});

  final VoidCallback onRiskTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _InitialsBadge(label: 'PS', size: 64),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Paying from', style: AppTextStyles.bodyLarge),
                    const VerticalGap(4),
                    Text('Priya Sharma', style: AppTextStyles.titleMedium),
                    const VerticalGap(6),
                    Text(
                      'Balance: ₹ 10,000 (Practice)',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const VerticalGap(28),
          Text('Paying to', style: AppTextStyles.bodyLarge),
          const VerticalGap(12),
          AppCard(
            color: AppColors.mutedSurface,
            padding: const EdgeInsets.all(16),
            radius: 12,
            child: Row(
              children: [
                const _InitialsBadge(label: 'RM', size: 48),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rahul Merchant (Practice)',
                        style: AppTextStyles.titleSmall,
                      ),
                      Text('+91 98765 43210', style: AppTextStyles.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(28),
          Text('Amount', style: AppTextStyles.bodyLarge),
          const VerticalGap(12),
          const AppTextField(hint: '₹ 0', keyboardType: TextInputType.number),
          const VerticalGap(16),
          AppCard(
            onTap: onRiskTap,
            color: AppColors.warningSoft,
            padding: const EdgeInsets.all(16),
            border: const BorderSide(color: AppColors.warningBorder),
            child: Row(
              children: [
                const AppIcon('warning', color: AppColors.warning),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Check details before sending money',
                    style: AppTextStyles.titleSmall.copyWith(
                      color: AppColors.warningText,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(16),
          Center(
            child: Text(
              'Tap the amount field to get the keyboard will appear here',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _InitialsBadge extends StatelessWidget {
  const _InitialsBadge({required this.label, required this.size});

  final String label;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Center(
        child: Text(
          label,
          style: AppTextStyles.titleSmall.copyWith(
            color: AppColors.primary,
            fontSize: size > 56 ? 22 : 16,
          ),
        ),
      ),
    );
  }
}

class _PracticeTool extends StatelessWidget {
  const _PracticeTool({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppIcon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySmall.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}

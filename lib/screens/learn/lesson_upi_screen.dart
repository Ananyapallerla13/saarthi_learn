part of '../saarthi_screens.dart';

class LessonUpiResponsiveScreen extends StatelessWidget {
  const LessonUpiResponsiveScreen({super.key});

  Future<void> _complete(BuildContext context, AppState state) async {
    await state.markLessonComplete();
    if (context.mounted) {
      pushRoute(context, RoutePaths.lessonCompletion);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ResponsiveScaffold(
      title: 'Digital Payments',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.categoryDigitalPayments,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                'account_balance_wallet',
                color: AppColors.textMuted,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text('Digital Payments', style: AppTextStyles.bodyLarge),
            ],
          ),
          const VerticalGap(36),
          Text(
            'How to send money with UPI',
            style: AppTextStyles.titleHero.copyWith(fontSize: 34),
          ),
          const VerticalGap(24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Step 2 of 5',
                style: AppTextStyles.label.copyWith(fontSize: 16),
              ),
              Text('40%', style: AppTextStyles.bodyLarge),
            ],
          ),
          const VerticalGap(8),
          const ProgressBar(value: 0.4, height: 8),
          const VerticalGap(24),
          AppCard(
            color: AppColors.disabledSurface,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                const AppIconBadge(
                  icon: 'check',
                  backgroundColor: Color(0xFFB87900),
                  color: Colors.white,
                  compact: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    '1. Open your UPI app',
                    style: AppTextStyles.bodyLarge.copyWith(
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            padding: EdgeInsets.zero,
            clip: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _PhoneMockCard(innerOnly: true),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Current Step', style: AppTextStyles.label),
                      const VerticalGap(16),
                      Text(
                        'Enter the amount you want to send',
                        style: AppTextStyles.titleLarge,
                      ),
                      const VerticalGap(24),
                      Text(
                        "Make sure to double-check the recipient's details before entering the amount. The money will be deducted instantly.",
                        style: AppTextStyles.bodyLarge.copyWith(fontSize: 18),
                      ),
                      const VerticalGap(28),
                      ResponsiveGrid(
                        metrics: metrics,
                        minCardWidth: 160,
                        maxColumns: 2,
                        children: const [
                          _ActionChoiceCard(
                            icon: 'record_voice_over',
                            title: 'Explain again',
                          ),
                          _ActionChoiceCard(
                            icon: 'replay',
                            title: 'Replay audio',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          const _ChecklistLine(text: '3. Enter UPI PIN'),
          const _ChecklistLine(text: '4. Wait for confirmation'),
          const _ChecklistLine(text: '5. Check balance'),
          const VerticalGap(24),
          AppButton(
            label: 'Continue to Next Step',
            height: 60,
            onPressed: () => _complete(context, state),
          ),
          const VerticalGap(12),
          AppButton(
            label: 'Save for Offline Reading',
            variant: AppButtonVariant.secondary,
            height: 52,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

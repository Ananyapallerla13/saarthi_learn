part of '../saarthi_screens.dart';

class SendMoneyPracticeResponsiveScreen extends StatelessWidget {
  const SendMoneyPracticeResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ResponsiveScaffold(
      title: 'Practice',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.practiceOverview,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _WarningBanner(
            title: 'PRACTICE ONLY — This is not real',
            body:
                'No real money will move. You can safely practice sending money here.',
          ),
          const VerticalGap(24),
          Text('Practice: Send money', style: AppTextStyles.titleLarge),
          const VerticalGap(16),
          AppCard(
            color: AppColors.primaryBright,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Step 3 of 5',
                  style: AppTextStyles.label.copyWith(
                    color: Colors.white.withValues(alpha: 0.78),
                    fontSize: 16,
                  ),
                ),
                const VerticalGap(20),
                Text(
                  'Tap the amount field and type\n₹500',
                  style: AppTextStyles.titleLarge.copyWith(color: Colors.white),
                ),
                const VerticalGap(28),
                Row(
                  children: [
                    _PracticeTool(icon: 'undo', label: 'Undo'),
                    const SizedBox(width: 32),
                    _PracticeTool(icon: 'volume_up', label: 'Replay audio'),
                    const Spacer(),
                    const AppIcon('south', color: Colors.white, size: 42),
                  ],
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          _PaymentPracticeCard(
            onRiskTap: () => pushRoute(context, RoutePaths.riskConfirmation),
          ),
          const VerticalGap(24),
          AppButton(
            label: 'Next step',
            icon: 'arrow_forward',
            height: 60,
            onPressed: () async {
              await state.advancePractice();
              if (context.mounted) {
                pushRoute(context, RoutePaths.guidedChecklistPractice);
              }
            },
          ),
          const VerticalGap(12),
          AppButton(
            label: 'Restart from beginning',
            variant: AppButtonVariant.secondary,
            height: 52,
            onPressed: () => state.resetPractice(),
          ),
        ],
      ),
    );
  }
}

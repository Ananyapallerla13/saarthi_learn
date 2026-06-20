part of '../saarthi_screens.dart';

class GuidedChecklistResponsiveScreen extends StatelessWidget {
  const GuidedChecklistResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ResponsiveScaffold(
      title: 'Practice Session',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.practiceOverview,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            color: AppColors.primarySofter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Step 3 of 6', style: AppTextStyles.label),
                const VerticalGap(8),
                Text(
                  'Pay a bill step by step',
                  style: AppTextStyles.titleLarge,
                ),
                const VerticalGap(8),
                Text(
                  'Follow the instructions carefully to complete the task.',
                  style: AppTextStyles.bodyLarge,
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _ChecklistLine(
                  text: 'Step 1: Open your banking app',
                  complete: true,
                ),
                _ChecklistLine(text: 'Step 2: Log in securely', complete: true),
                _ChecklistLine(
                  text: 'Step 3: Open the bill section',
                  complete: true,
                ),
                _ChecklistLine(text: 'Step 4: Download the bill'),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            color: AppColors.primarySofter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const StatusPill(label: 'Step 3'),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const AppIcon('volume_up', size: 18),
                      label: Text(
                        'Replay',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const VerticalGap(12),
                Text(
                  'Open the bill section in your app',
                  style: AppTextStyles.titleMedium,
                ),
                const VerticalGap(20),
                AppButton(
                  label: 'Tap Here',
                  onPressed: () => state.advancePractice(),
                ),
              ],
            ),
          ),
          const VerticalGap(16),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 180,
            maxColumns: 2,
            children: const [
              _ActionChoiceCard(icon: 'replay', title: 'Repeat'),
              _ActionChoiceCard(icon: 'help_outline', title: 'Explain'),
            ],
          ),
          const VerticalGap(24),
          AppButton(
            label: 'Mark as complete',
            height: 60,
            onPressed: () async {
              await state.completePractice();
              if (context.mounted) {
                pushRoute(context, RoutePaths.practiceComplete);
              }
            },
          ),
          const VerticalGap(12),
          AppButton(
            label: 'Next step',
            icon: 'arrow_forward',
            variant: AppButtonVariant.secondary,
            height: 52,
            onPressed: () => state.advancePractice(),
          ),
          const VerticalGap(12),
          Center(
            child: TextButton(
              onPressed: () => state.resetPractice(),
              child: Text(
                'Restart from beginning',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

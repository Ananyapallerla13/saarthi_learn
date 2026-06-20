part of '../saarthi_screens.dart';

class SandboxErrorResponsiveScreen extends StatelessWidget {
  const SandboxErrorResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ResponsiveScaffold(
      title: 'Learning Sandbox',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.sendMoneyPractice,
      activeSection: AppSection.practice,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            color: AppColors.dangerSoft,
            padding: const EdgeInsets.all(20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppIcon('info', color: AppColors.danger, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "It’s okay, let’s try again",
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.danger,
                        ),
                      ),
                      const VerticalGap(6),
                      Text(
                        'You tapped the wrong area. Here is what to do.',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.danger,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppTextField(hint: 'Card Number'),
                const VerticalGap(12),
                const AppTextField(hint: 'Expiration Date'),
                const VerticalGap(20),
                AppCard(
                  color: AppColors.primarySofter,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const AppIcon(
                        'touch_app',
                        color: AppColors.primaryBright,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Mistakes help you learn. There is no penalty here.',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 220,
            maxColumns: 3,
            children: [
              AppButton(
                label: 'Listen again',
                variant: AppButtonVariant.secondary,
                onPressed: () =>
                    pushRoute(context, RoutePaths.sendMoneyPractice),
              ),
              AppButton(
                label: 'Show me an example',
                variant: AppButtonVariant.ghost,
                onPressed: () =>
                    pushRoute(context, RoutePaths.sendMoneyPractice),
              ),
              AppButton(
                label: 'Restart this step',
                icon: 'refresh',
                onPressed: () async {
                  await state.resetPractice();
                  if (context.mounted) {
                    replaceRoute(context, RoutePaths.sendMoneyPractice);
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

part of '../saarthi_screens.dart';

class PracticeCompleteResponsiveScreen extends StatelessWidget {
  const PracticeCompleteResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ResponsiveScaffold(
      title: 'Practice complete',
      showBack: true,
      fallbackRoute: RoutePaths.practiceOverview,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const AppIconBadge(
            icon: 'check_circle',
            backgroundColor: AppColors.primary,
            color: Colors.white,
            size: 88,
            iconSize: 48,
          ),
          const VerticalGap(24),
          Text('Practice done!', style: AppTextStyles.titleHero),
          const VerticalGap(12),
          Text(
            'You practiced 5 steps without mistakes. Your confidence is growing.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLarge,
          ),
          const VerticalGap(32),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Confidence Level', style: AppTextStyles.titleSmall),
                const VerticalGap(16),
                const ProgressBar(value: 0.78, height: 12),
                const VerticalGap(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Beginner', style: AppTextStyles.bodySmall),
                    Row(
                      children: [
                        const AppIcon('trending_up', color: AppColors.success),
                        const SizedBox(width: 8),
                        Text(
                          'Significant Growth',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                    Text('Proficient', style: AppTextStyles.bodySmall),
                  ],
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          AppButton(
            label: 'Try it in a real app',
            height: 60,
            onPressed: () => pushRoute(context, RoutePaths.guidedWebHelp),
          ),
          const VerticalGap(12),
          AppButton(
            label: 'Practice again',
            icon: 'refresh',
            variant: AppButtonVariant.secondary,
            height: 52,
            onPressed: () async {
              await state.resetPractice();
              if (context.mounted) {
                replaceRoute(context, RoutePaths.practiceOverview);
              }
            },
          ),
        ],
      ),
    );
  }
}

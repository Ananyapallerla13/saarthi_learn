part of '../saarthi_screens.dart';

class GuidedHelpAssistAnalysisResponsiveScreen extends StatelessWidget {
  const GuidedHelpAssistAnalysisResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Guided Web Help',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.guidedWebHelp,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            color: AppColors.softSurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Screen Analysis Preview',
                  style: AppTextStyles.titleSmall,
                ),
                const VerticalGap(16),
                const AppTextField(hint: 'Full Name'),
                const VerticalGap(12),
                const AppTextField(hint: 'Aadhaar Number'),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _CardHeading(
                  icon: 'info',
                  title: 'What this screen means',
                ),
                const VerticalGap(12),
                Text(
                  'This is a form to check your Aadhaar details. You need to fill in your name and Aadhaar number.',
                  style: AppTextStyles.bodyLarge,
                ),
              ],
            ),
          ),
          const VerticalGap(16),
          AppCard(
            color: AppColors.primarySofter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Next Step', style: AppTextStyles.label),
                const VerticalGap(8),
                Text(
                  'Tap the first box and type your full name.',
                  style: AppTextStyles.titleMedium,
                ),
              ],
            ),
          ),
          const VerticalGap(16),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 220,
            maxColumns: 2,
            children: const [
              _ActionChoiceCard(
                icon: 'translate',
                title: 'Translate difficult words',
              ),
              _ActionChoiceCard(icon: 'help', title: 'Explain this'),
            ],
          ),
          const VerticalGap(16),
          const _WarningBanner(
            title: 'Important',
            body: 'You are about to submit. Please check your details first.',
          ),
          const VerticalGap(24),
          AppCard(
            color: AppColors.softSurface,
            child: Row(
              children: [
                const AppIconButton(icon: 'replay', onPressed: null),
                const SizedBox(width: 12),
                const Expanded(
                  child: AppButton(label: 'play_arrow', onPressed: null),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primarySoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const AppIcon('speed', size: 18),
                      const SizedBox(width: 6),
                      Text(
                        'Slow',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.primary,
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
            maxColumns: 2,
            children: [
              AppButton(
                label: 'Escalate to helper',
                onPressed: () => pushRoute(context, RoutePaths.liveHelper),
              ),
              AppButton(
                label: 'Report confusion',
                variant: AppButtonVariant.secondary,
                onPressed: () => pushRoute(context, RoutePaths.liveHelper),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

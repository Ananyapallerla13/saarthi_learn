part of '../saarthi_screens.dart';

class SafePracticeResponsiveScreen extends StatelessWidget {
  const SafePracticeResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Privacy',
      showBack: true,
      headerTrailingLabel: 'Skip',
      onHeaderTrailingPressed: () =>
          pushRoute(context, RoutePaths.trustedHelperSetup),
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const AppIconBadge(
            icon: 'shield_locked',
            backgroundColor: AppColors.primarySoft,
            color: AppColors.primaryAlt,
            size: 96,
            iconSize: 44,
          ),
          const VerticalGap(44),
          Text(
            'Your Data Your Rules.',
            textAlign: TextAlign.center,
            style: AppTextStyles.titleHero.copyWith(fontSize: 32),
          ),
          const VerticalGap(12),
          Text(
            'We only ask for what we need to make your experience better, and we guard it carefully.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLarge.copyWith(fontSize: 20, height: 1.6),
          ),
          const VerticalGap(56),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 260,
            children: const [
              _InfoFeatureCard(
                icon: 'insights',
                title: 'Why we collect it',
                body:
                    'To personalize your learning journey and track your progress. No unnecessary snooping.',
              ),
              _InfoFeatureCard(
                icon: 'enhanced_encryption',
                title: 'How we protect it',
                body:
                    'Your information is scrambled with bank-level encryption. Safe, sound, and secure.',
              ),
            ],
          ),
          const VerticalGap(24),
          AppCard(
            color: AppColors.primaryBright,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const AppIconBadge(
                  icon: 'shield',
                  backgroundColor: Color(0x33FFFFFF),
                  color: Colors.white,
                  size: 72,
                  iconSize: 34,
                ),
                const VerticalGap(24),
                Text(
                  'You stay in control',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.titleLarge.copyWith(color: Colors.white),
                ),
                const VerticalGap(20),
                Text(
                  'Change your mind anytime. You can easily adjust your preferences or delete your data completely from the settings menu.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: Colors.white.withValues(alpha: 0.86),
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(56),
          AppButton(
            label: 'Continue',
            height: 60,
            onPressed: () => pushRoute(context, RoutePaths.trustedHelperSetup),
          ),
          const VerticalGap(16),
          Center(
            child: Text(
              'Read Full Privacy Policy',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

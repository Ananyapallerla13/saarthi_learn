part of '../saarthi_screens.dart';

class TrustedHelperResponsiveScreen extends StatelessWidget {
  const TrustedHelperResponsiveScreen({super.key});

  Future<void> _finish(BuildContext context, AppState state) async {
    await state.completeTrustedHelperSetup();
    await state.completeOnboarding();
    if (context.mounted) {
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(RoutePaths.home, (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ResponsiveScaffold(
      title: 'Trusted Helper',
      showBack: true,
      headerTrailingLabel: 'Skip',
      onHeaderTrailingPressed: () => _finish(context, state),
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Setup a Trusted Helper', style: AppTextStyles.titleHero),
          const VerticalGap(12),
          Text(
            'You can optionally invite someone you trust to help manage your account and assist if you ever need guidance.',
            style: AppTextStyles.bodyLarge,
          ),
          const VerticalGap(24),
          AppCard(
            color: AppColors.primarySofter,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppIconBadge(icon: 'shield_person'),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'What is a Trusted Helper?',
                        style: AppTextStyles.titleMedium,
                      ),
                      const VerticalGap(8),
                      Text(
                        'A family member or close friend who can securely access your app settings, view important alerts, and assist you remotely.',
                        style: AppTextStyles.bodyLarge,
                      ),
                      const VerticalGap(8),
                      Text(
                        'This is completely optional and can be removed at any time.',
                        style: AppTextStyles.titleSmall.copyWith(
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
          Text(
            'How would you like to invite them?',
            style: AppTextStyles.titleSmall,
          ),
          const VerticalGap(16),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 210,
            children: [
              _ActionChoiceCard(
                icon: 'smartphone',
                title: 'Add by Phone',
                onTap: () => _finish(context, state),
              ),
              _ActionChoiceCard(
                icon: 'mail',
                title: 'Add by Email',
                onTap: () => _finish(context, state),
              ),
              _ActionChoiceCard(
                icon: 'person_add',
                title: 'Invite Helper Manually',
                onTap: () => _finish(context, state),
              ),
              _ActionChoiceCard(
                icon: 'groups',
                title: 'Helper From Community',
                onTap: () => _finish(context, state),
              ),
            ],
          ),
          const VerticalGap(24),
          AppButton(
            label: 'Home',
            height: 60,
            onPressed: () => _finish(context, state),
          ),
          const VerticalGap(12),
          AppButton(
            label: 'Skip for now',
            variant: AppButtonVariant.secondary,
            height: 52,
            onPressed: () => _finish(context, state),
          ),
        ],
      ),
    );
  }
}

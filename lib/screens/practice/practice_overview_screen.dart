part of '../saarthi_screens.dart';

class PracticeOverviewResponsiveScreen extends StatelessWidget {
  const PracticeOverviewResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Practice',
      showProfile: true,
      activeSection: AppSection.practice,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hone your skills in a safe space.',
            style: AppTextStyles.titleHero.copyWith(fontSize: 30),
          ),
          const VerticalGap(12),
          Text(
            "Take time to apply what you've learned. Whether through guided steps or open exploration, this space is for your growth.",
            style: AppTextStyles.bodyLarge.copyWith(fontSize: 18),
          ),
          const VerticalGap(24),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 260,
            children: [
              _PracticeModeCard(
                icon: 'science',
                title: 'Sandbox Practice',
                body:
                    'Try tasks safely with no real risk. Mistakes are entirely okay and part of the process.',
                button: 'Start sandbox',
                primary: true,
                onTap: () => pushRoute(context, RoutePaths.sendMoneyPractice),
              ),
              _PracticeModeCard(
                icon: 'checklist',
                title: 'Guided Checklist Practice',
                body:
                    'Follow established steps one at a time with structured guidance throughout the task.',
                button: 'Start checklist',
                onTap: () =>
                    pushRoute(context, RoutePaths.guidedChecklistPractice),
              ),
              _PracticeModeCard(
                icon: 'history',
                title: 'Practice History',
                body:
                    'Review past sessions to see what you have practiced before and track your consistency.',
                button: 'View history',
                onTap: () => pushRoute(context, RoutePaths.sandboxError),
              ),
            ],
          ),
          const VerticalGap(32),
          Text(
            'Your Journey',
            style: AppTextStyles.bodyMedium.copyWith(letterSpacing: 1.4),
          ),
          const VerticalGap(16),
          AppCard(
            color: const Color(0xFFE4E4E6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'You are improving with steady consistency.',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const VerticalGap(16),
                const ProgressBar(
                  value: 0.67,
                  height: 4,
                  backgroundColor: Color(0xFFAEAEB1),
                ),
                const VerticalGap(28),
                Row(
                  children: [
                    Expanded(
                      child: _StatBlock(value: '3', label: 'Lessons completed'),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _StatBlock(value: '2', label: 'Practice sessions'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

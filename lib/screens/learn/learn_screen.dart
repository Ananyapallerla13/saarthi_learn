part of '../saarthi_screens.dart';

class LearnResponsiveScreen extends StatelessWidget {
  const LearnResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Learn',
      showProfile: true,
      activeSection: AppSection.learn,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SearchCard(placeholder: 'Search lessons...'),
          const VerticalGap(24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              _FilterChip(label: 'All', selected: true),
              _FilterChip(label: 'Recommended'),
              _FilterChip(label: 'Saved Offline'),
            ],
          ),
          const VerticalGap(32),
          Text('Jump back in', style: AppTextStyles.titleSmall),
          const VerticalGap(16),
          _ContinueLessonCard(
            title: 'How to use WhatsApp',
            label: 'In Progress',
            labelIcon: 'schedule',
            asset: AppAssets.learnWhatsApp,
            imageHeight: 144,
            progressLabel: 'Module 3 of 5',
            onPressed: () =>
                pushRoute(context, RoutePaths.categoryDigitalPayments),
          ),
          const VerticalGap(32),
          Text('Explore Categories', style: AppTextStyles.titleSmall),
          const VerticalGap(16),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 300,
            maxColumns: 2,
            children: [
              _CategoryCard(
                'Healthcare',
                '12 lessons',
                'local_hospital',
                () {},
                asset: AppAssets.categoryHealthcare,
              ),
              _CategoryCard(
                'Communication',
                '8 lessons',
                'chat',
                () {},
                asset: AppAssets.categoryCommunication,
              ),
              _CategoryCard(
                'Jobs and Everyday Tasks',
                '15 lessons',
                'work',
                () {},
                asset: AppAssets.categoryJobs,
              ),
              _CategoryCard(
                'Digital Payments',
                '10 lessons',
                'account_balance_wallet',
                () => pushRoute(context, RoutePaths.categoryDigitalPayments),
                asset: AppAssets.categoryDigitalPayments,
              ),
              _CategoryCard(
                'Government Services',
                '8 lessons',
                'account_balance',
                () {},
                asset: AppAssets.categoryGovernmentServices,
              ),
              _CategoryCard(
                'Safety and Scam Awareness',
                '14 lessons',
                'shield_lock',
                () {},
                asset: AppAssets.categorySafety,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

part of '../saarthi_screens.dart';

class CategoryDigitalPaymentsResponsiveScreen extends StatelessWidget {
  const CategoryDigitalPaymentsResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessons = [
      (
        'What is UPI?',
        'A simple way to send money',
        'Completed',
        '5 min',
        AppAssets.lessonWhatIsUpi,
      ),
      (
        'How to send money',
        'Step-by-step transfer guide',
        'In Progress',
        '8 min',
        AppAssets.lessonSendMoney,
      ),
      (
        'How to pay bills online',
        'Pay electricity and water bills',
        'Not started',
        '6 min',
        AppAssets.lessonPayBills,
      ),
      (
        'Checking your balance',
        'See how much money you have',
        'Not started',
        '4 min',
        AppAssets.lessonBalance,
      ),
      (
        'Staying safe while paying',
        'Protect yourself from scams',
        'Not started',
        '10 min',
        AppAssets.lessonSafety,
      ),
    ];

    return ResponsiveScaffold(
      title: 'Learn > Digital Payments',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.learn,
      activeSection: AppSection.learn,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            color: AppColors.surface,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  width: 56,
                  height: 56,
                  child: AppIllustration(
                    height: 56,
                    icon: 'account_balance_wallet',
                    asset: AppAssets.categoryDigitalPayments,
                    fit: BoxFit.contain,
                    radius: 16,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Digital Payments', style: AppTextStyles.titleLarge),
                      const VerticalGap(8),
                      Text(
                        'Learn to pay safely using your phone',
                        style: AppTextStyles.bodyLarge,
                      ),
                      const VerticalGap(16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: const [
                          StatusPill(label: 'Offline', icon: 'cloud_off'),
                          StatusPill(
                            label: 'Voice support',
                            icon: 'record_voice_over',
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
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 320,
            maxColumns: metrics.isDesktop ? 3 : 2,
            children: [
              for (final lesson in lessons)
                _LessonListCard(
                  title: lesson.$1,
                  subtitle: lesson.$2,
                  status: lesson.$3,
                  minutes: lesson.$4,
                  asset: lesson.$5,
                  onTap: () => pushRoute(context, RoutePaths.lessonUpi),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

part of '../saarthi_screens.dart';

class HomeResponsiveScreen extends StatelessWidget {
  const HomeResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Saarthi Learn',
      headerIcon: 'waving_hand',
      showProfile: true,
      activeSection: AppSection.home,
      body: (context, metrics) => metrics.isDesktop
          ? _HomeDesktopContent(metrics: metrics)
          : _HomeDefaultContent(metrics: metrics),
    );
  }
}

class _HomeDefaultContent extends StatelessWidget {
  const _HomeDefaultContent({required this.metrics});

  final ResponsiveMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ResponsiveGrid(
          metrics: metrics,
          minCardWidth: 300,
          maxColumns: 2,
          children: [
            _ContinueLessonCard(
              title: 'How to send money with UPI',
              label: 'Continue where you left off',
              asset: AppAssets.homeContinue,
              onPressed: () =>
                  pushRoute(context, RoutePaths.categoryDigitalPayments),
            ),
            _TodayGoalCard(),
          ],
        ),
        const VerticalGap(32),
        SectionTitle('Recommended Next Lesson'),
        const VerticalGap(16),
        _LessonPromoCard(
          title: 'Secure Digital Payments',
          description:
              'Learn the best practices to keep your money safe while transacting online. Understand OTPs, phishing, and secure apps.',
          tag: 'Finance',
          minutes: '8 min',
          asset: AppAssets.homeRecommended,
          onTap: () => pushRoute(context, RoutePaths.categoryDigitalPayments),
        ),
        const VerticalGap(32),
        _QuickStartSection(metrics: metrics),
        const VerticalGap(32),
        _GuidedSupportCard(),
      ],
    );
  }
}

class _HomeDesktopContent extends StatelessWidget {
  const _HomeDesktopContent({required this.metrics});

  final ResponsiveMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 7,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ContinueLessonCard(
                title: 'How to send money with UPI',
                label: 'Continue where you left off',
                asset: AppAssets.homeContinue,
                onPressed: () =>
                    pushRoute(context, RoutePaths.categoryDigitalPayments),
              ),
              const VerticalGap(32),
              SectionTitle('Recommended Next Lesson'),
              const VerticalGap(16),
              _LessonPromoCard(
                title: 'Secure Digital Payments',
                description:
                    'Learn the best practices to keep your money safe while transacting online. Understand OTPs, phishing, and secure apps.',
                tag: 'Finance',
                minutes: '8 min',
                asset: AppAssets.homeRecommended,
                onTap: () =>
                    pushRoute(context, RoutePaths.categoryDigitalPayments),
              ),
              const VerticalGap(32),
              _GuidedSupportCard(),
            ],
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TodayGoalCard(),
              const VerticalGap(32),
              _QuickStartSection(metrics: metrics, maxColumns: 2),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickStartSection extends StatelessWidget {
  const _QuickStartSection({required this.metrics, this.maxColumns});

  final ResponsiveMetrics metrics;
  final int? maxColumns;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle('Quick Start a Task'),
        const VerticalGap(16),
        ResponsiveGrid(
          metrics: metrics,
          minCardWidth: 140,
          maxColumns: maxColumns ?? (metrics.isMobile ? 2 : 3),
          allowMobileColumns: true,
          children: [
            _QuickTaskCard(
              title: 'Pay Bills',
              asset: AppAssets.quickPayBills,
              onTap: () => pushRoute(context, RoutePaths.guidedWebHelp),
            ),
            _QuickTaskCard(
              title: 'Send Money',
              asset: AppAssets.quickSendMoney,
              onTap: () => pushRoute(context, RoutePaths.sendMoneyPractice),
            ),
            _QuickTaskCard(
              title: 'Fill Forms',
              asset: AppAssets.quickFillForms,
              onTap: () {},
            ),
            _QuickTaskCard(
              title: 'Government Services',
              asset: AppAssets.quickGovernmentServices,
              onTap: () {},
            ),
            _QuickTaskCard(
              title: 'Health',
              asset: AppAssets.quickHealth,
              onTap: () {},
            ),
            _QuickTaskCard(
              title: 'Others',
              asset: AppAssets.quickOthers,
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }
}

class _GuidedSupportCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.primaryBright,
      onTap: () => pushRoute(context, RoutePaths.guidedWebHelp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppIconBadge(
            icon: 'explore',
            backgroundColor: Colors.white,
            color: AppColors.primaryAlt,
          ),
          const VerticalGap(20),
          Text(
            'Guided real site support',
            style: AppTextStyles.titleMedium.copyWith(color: Colors.white),
          ),
          const VerticalGap(8),
          Text(
            'Learn by doing in a safe, guided environment.',
            style: AppTextStyles.bodyLarge.copyWith(
              color: Colors.white.withValues(alpha: 0.82),
            ),
          ),
          const VerticalGap(20),
          AppButton(
            label: 'Get help with a real website',
            variant: AppButtonVariant.secondary,
            onPressed: () => pushRoute(context, RoutePaths.guidedWebHelp),
          ),
        ],
      ),
    );
  }
}

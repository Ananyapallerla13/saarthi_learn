part of '../saarthi_screens.dart';

class GuidedWebHelpResponsiveScreen extends StatelessWidget {
  const GuidedWebHelpResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Guided Web Help',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.help,
      activeSection: AppSection.help,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Get help with a real website', style: AppTextStyles.titleHero),
          const VerticalGap(12),
          Text(
            'Paste a website link below and we will guide you through it safely.',
            style: AppTextStyles.bodyLarge,
          ),
          const VerticalGap(24),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Paste website link here',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.text.withValues(alpha: 0.55),
                    ),
                  ),
                ),
                const AppIcon('content_paste', color: AppColors.primary),
              ],
            ),
          ),
          const VerticalGap(16),
          AppButton(
            label: 'Start guided help',
            icon: 'arrow_forward',
            height: 60,
            onPressed: () => pushRoute(context, RoutePaths.assistAnalysis),
          ),
          const VerticalGap(32),
          Text('Supported services', style: AppTextStyles.titleSmall),
          const VerticalGap(16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              StatusPill(label: 'IRCTC'),
              StatusPill(label: 'Aadhaar Services'),
              StatusPill(label: 'EPFO'),
              StatusPill(label: 'PMJAY Health'),
              StatusPill(label: 'Common Service Centre'),
            ],
          ),
          const VerticalGap(32),
          Text('Recent assisted tasks', style: AppTextStyles.titleSmall),
          const VerticalGap(16),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 300,
            maxColumns: 2,
            children: [
              _RecentTaskCard(
                tag: 'IRCTC TICKET BOOKING',
                title: 'Book train to Delhi',
                date: 'Oct 24, 2023',
                icon: 'train',
                onTap: () => pushRoute(context, RoutePaths.assistAnalysis),
              ),
              _RecentTaskCard(
                tag: 'AADHAAR UPDATE',
                title: 'Update address proof',
                date: 'Oct 12, 2023',
                icon: 'support_agent',
                onTap: () => pushRoute(context, RoutePaths.assistAnalysis),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

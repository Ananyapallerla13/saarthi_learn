part of '../saarthi_screens.dart';

class LessonCompletionResponsiveScreen extends StatelessWidget {
  const LessonCompletionResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Lesson complete',
      showBack: true,
      fallbackRoute: RoutePaths.learn,
      activeSection: AppSection.learn,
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
          Text(
            'Lesson complete!',
            textAlign: TextAlign.center,
            style: AppTextStyles.titleHero,
          ),
          const VerticalGap(12),
          Text(
            'You now know how to send money with UPI. Well done.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLarge,
          ),
          const VerticalGap(32),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _CardHeading(icon: 'summarize', title: 'Quick Recap'),
                VerticalGap(16),
                _NumberedLine(number: '1', text: 'Open your UPI app'),
                _NumberedLine(number: '2', text: 'Enter amount and receiver'),
                _NumberedLine(number: '3', text: 'Confirm with your PIN'),
              ],
            ),
          ),
          const VerticalGap(24),
          AppButton(
            label: 'Practice this now',
            icon: 'arrow_forward',
            height: 60,
            onPressed: () => pushRoute(context, RoutePaths.sendMoneyPractice),
          ),
          const VerticalGap(12),
          AppButton(
            label: 'Next lesson: Pay bills online',
            variant: AppButtonVariant.secondary,
            height: 52,
            onPressed: () =>
                pushRoute(context, RoutePaths.categoryDigitalPayments),
          ),
          const VerticalGap(24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Suggested next lesson',
              style: AppTextStyles.bodyMedium,
            ),
          ),
          const VerticalGap(12),
          _LessonListCard(
            title: 'Pay bills online',
            subtitle: 'Suggested next lesson',
            status: 'Next',
            minutes: '8 min',
            onTap: () => pushRoute(context, RoutePaths.categoryDigitalPayments),
          ),
        ],
      ),
    );
  }
}

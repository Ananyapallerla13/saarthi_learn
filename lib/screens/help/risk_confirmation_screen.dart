part of '../saarthi_screens.dart';

class RiskConfirmationResponsiveScreen extends StatelessWidget {
  const RiskConfirmationResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Update Aadhaar',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.sendMoneyPractice,
      maxFrameWidth: 560,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            color: AppColors.softSurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                ReadOnlyInfoBox(label: 'Full Name'),
                VerticalGap(12),
                ReadOnlyInfoBox(label: 'Aadhaar Number'),
                VerticalGap(12),
                ReadOnlyInfoBox(label: 'Address proof'),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: AppIconBadge(
                    icon: 'task_alt',
                    backgroundColor: Color(0x33AD40F9),
                    color: AppColors.primaryAlt,
                    size: 64,
                    iconSize: 36,
                  ),
                ),
                const VerticalGap(20),
                Text(
                  'Are you sure you want to submit?',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.titleLarge,
                ),
                const VerticalGap(20),
                const _InfoCallout(
                  icon: 'info',
                  text:
                      'You are about to submit your Aadhaar update request. This cannot be undone easily.',
                ),
                const VerticalGap(12),
                const _InfoCallout(
                  icon: 'forward_to_inbox',
                  text:
                      'Your form will be sent to the Aadhaar office. You will receive an SMS confirmation.',
                ),
                const VerticalGap(24),
                AppButton(
                  label: 'Yes, confirm and submit',
                  icon: 'arrow_forward',
                  height: 60,
                  onPressed: () => pushRoute(context, RoutePaths.sandboxError),
                ),
                const VerticalGap(12),
                AppButton(
                  label: 'Cancel, go back and check',
                  icon: 'arrow_forward',
                  variant: AppButtonVariant.secondary,
                  height: 52,
                  onPressed: () =>
                      replaceRoute(context, RoutePaths.sendMoneyPractice),
                ),
                const VerticalGap(16),
                Text(
                  'You can always contact the helpline if you need help after submitting.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

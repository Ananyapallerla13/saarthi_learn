part of '../saarthi_screens.dart';

class LiveHelperResponsiveScreen extends StatelessWidget {
  const LiveHelperResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Live Helper',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.help,
      activeSection: AppSection.help,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            color: AppColors.successSoft,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const AppIcon(
                  'fiber_manual_record',
                  color: AppColors.successBright,
                  size: 18,
                ),
                const SizedBox(width: 10),
                Text(
                  'Helper online',
                  style: AppTextStyles.titleSmall.copyWith(
                    color: const Color(0xFF15803D),
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            child: Column(
              children: [
                const AppIconBadge(
                  icon: 'support_agent',
                  backgroundColor: AppColors.mutedSurface,
                  color: AppColors.text,
                  size: 96,
                  iconSize: 48,
                ),
                const VerticalGap(16),
                Text('Asha is explaining...', style: AppTextStyles.titleMedium),
                const VerticalGap(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    AppIconButton(icon: 'mic_off', onPressed: null),
                    SizedBox(width: 16),
                    AppIconButton(icon: 'volume_up', onPressed: null),
                    SizedBox(width: 16),
                    AppIconButton(
                      icon: 'call_end',
                      backgroundColor: Color(0xFFBA1A1A),
                      color: Colors.white,
                      onPressed: null,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            color: const Color(0xFFF0F3FF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _CardHeading(icon: 'screen_share', title: 'Your Screen'),
                const VerticalGap(16),
                const AppTextField(hint: 'Full name'),
                const VerticalGap(12),
                AppCard(
                  color: AppColors.primaryBright,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Text(
                        'Tap here first',
                        style: AppTextStyles.titleSmall.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      const AppIcon('touch_app', color: Colors.white),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(24),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _CardHeading(
                  icon: 'chat',
                  title: 'What your helper is saying',
                ),
                const VerticalGap(12),
                Text(
                  '"Type your full name in this box. I will guide you, but you are in control."',
                  style: AppTextStyles.bodyLarge,
                ),
                const VerticalGap(16),
                AppButton(
                  label: 'play_arrow',
                  variant: AppButtonVariant.secondary,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const VerticalGap(16),
          const _InfoCallout(
            icon: 'info',
            text:
                'You control the screen. Your helper can explain, but cannot submit anything for you.',
          ),
          const VerticalGap(24),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 220,
            maxColumns: 3,
            children: [
              AppButton(
                label: 'Continue with helper',
                onPressed: () => replaceRoute(context, RoutePaths.help),
              ),
              AppButton(
                label: 'Pause sharing',
                variant: AppButtonVariant.secondary,
                onPressed: () => replaceRoute(context, RoutePaths.help),
              ),
              AppButton(
                label: 'Report confusion',
                variant: AppButtonVariant.ghost,
                onPressed: () => pushRoute(context, RoutePaths.sandboxError),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

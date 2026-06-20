part of '../saarthi_screens.dart';

class WelcomeResponsiveScreen extends StatelessWidget {
  const WelcomeResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Welcome',
      showHeader: false,
      pageColor: AppColors.surface,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconButton(
                icon: 'close',
                color: Colors.black.withValues(alpha: 0.38),
                onPressed: () => navigateBack(context, RoutePaths.language),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => pushRoute(context, RoutePaths.safePractice),
                child: Text(
                  'Skip',
                  style: AppTextStyles.titleSmall.copyWith(
                    color: AppColors.primary,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
          VerticalGap(metrics.isMobile ? 64 : 40),
          _WelcomeHeroImage(height: metrics.isMobile ? 330 : 380),
          const VerticalGap(44),
          Text(
            'Welcome to Saarthi',
            style: AppTextStyles.titleHero.copyWith(
              fontSize: metrics.isMobile ? 40 : 44,
              height: 1.12,
            ),
          ),
          const VerticalGap(20),
          Text(
            'We help you navigate daily digital tasks with ease and confidence.',
            style: AppTextStyles.bodyLarge.copyWith(fontSize: 20, height: 1.6),
          ),
          const VerticalGap(40),
          AppCard(
            color: const Color(0xFFEEEEEF),
            radius: 24,
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIconBadge(
                  icon: 'play_arrow',
                  backgroundColor: Colors.white,
                  color: AppColors.primary,
                  size: 58,
                  iconSize: 28,
                ),
                const SizedBox(width: 18),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Listen', style: AppTextStyles.titleSmall),
                      Text(
                        'Audio introduction',
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          VerticalGap(metrics.isMobile ? 72 : 40),
          AppButton(
            label: 'Next',
            icon: 'arrow_forward',
            height: 60,
            onPressed: () => pushRoute(context, RoutePaths.safePractice),
          ),
        ],
      ),
    );
  }
}

class _WelcomeHeroImage extends StatelessWidget {
  const _WelcomeHeroImage({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        AppIllustration(
          height: height,
          icon: 'verified',
          asset: AppAssets.welcomeHero,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          radius: 28,
        ),
        Positioned(
          right: 22,
          bottom: 22,
          child: Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x11000000),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
              child: AppIconBadge(
                icon: 'verified',
                backgroundColor: AppColors.primary,
                color: Colors.white,
                size: 56,
                iconSize: 30,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

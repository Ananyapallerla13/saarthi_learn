part of '../saarthi_screens.dart';

class LanguageResponsiveScreen extends StatelessWidget {
  const LanguageResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final languages = [
      ('Hindi', 'हिंदी'),
      ('Marathi', 'मराठी'),
      ('Telugu', 'తెలుగు'),
      ('Tamil', 'தமிழ்'),
      ('Kannada', 'ಕನ್ನಡ'),
    ];

    return ResponsiveScaffold(
      title: 'Language Selection',
      showBack: true,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: AppTextStyles.titleHero.copyWith(
                color: const Color(0xFF2D2F30),
              ),
              children: [
                const TextSpan(text: 'Choose your\n'),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryTint,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Text(
                      'language',
                      style: AppTextStyles.titleHero.copyWith(
                        color: const Color(0xFF8B05D8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const VerticalGap(12),
          Text(
            'Which language do you want to learn in?',
            style: AppTextStyles.bodyLarge.copyWith(
              color: const Color(0xFF5A5C5D),
              height: 1.83,
            ),
          ),
          const VerticalGap(32),
          for (final language in languages) ...[
            _LanguageCard(
              title: language.$1,
              nativeTitle: language.$2,
              selected: state.selectedLanguage == language.$1,
              onTap: () => state.selectLanguage(language.$1),
            ),
            const VerticalGap(16),
          ],
          const VerticalGap(16),
          AppButton(
            label: 'Continue',
            height: 60,
            onPressed: () => pushRoute(context, RoutePaths.welcome),
          ),
          const VerticalGap(16),
          Center(
            child: Text(
              'Change later in profile',
              style: AppTextStyles.bodyMedium.copyWith(
                color: const Color(0xFF5A5C5D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

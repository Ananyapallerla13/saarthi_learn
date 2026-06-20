import 'package:flutter/material.dart';

import '../screens/saarthi_screens.dart';
import 'route_paths.dart';

class AppRoutes {
  static const language = RoutePaths.language;
  static const welcome = RoutePaths.welcome;
  static const safePractice = RoutePaths.safePractice;
  static const trustedHelperSetup = RoutePaths.trustedHelperSetup;
  static const home = RoutePaths.home;
  static const learn = RoutePaths.learn;
  static const categoryDigitalPayments = RoutePaths.categoryDigitalPayments;
  static const lessonUpi = RoutePaths.lessonUpi;
  static const lessonCompletion = RoutePaths.lessonCompletion;
  static const practiceOverview = RoutePaths.practiceOverview;
  static const sendMoneyPractice = RoutePaths.sendMoneyPractice;
  static const sandboxError = RoutePaths.sandboxError;
  static const guidedChecklistPractice = RoutePaths.guidedChecklistPractice;
  static const practiceComplete = RoutePaths.practiceComplete;
  static const guidedWebHelp = RoutePaths.guidedWebHelp;
  static const assistAnalysis = RoutePaths.assistAnalysis;
  static const liveHelper = RoutePaths.liveHelper;
  static const help = RoutePaths.help;
  static const profile = RoutePaths.profile;
  static const riskConfirmation = RoutePaths.riskConfirmation;

  static Map<String, WidgetBuilder> get routes => {
    language: (_) => const LanguageResponsiveScreen(),
    welcome: (_) => const WelcomeResponsiveScreen(),
    safePractice: (_) => const SafePracticeResponsiveScreen(),
    trustedHelperSetup: (_) => const TrustedHelperResponsiveScreen(),
    home: (_) => const HomeResponsiveScreen(),
    learn: (_) => const LearnResponsiveScreen(),
    categoryDigitalPayments: (_) =>
        const CategoryDigitalPaymentsResponsiveScreen(),
    lessonUpi: (_) => const LessonUpiResponsiveScreen(),
    lessonCompletion: (_) => const LessonCompletionResponsiveScreen(),
    practiceOverview: (_) => const PracticeOverviewResponsiveScreen(),
    sendMoneyPractice: (_) => const SendMoneyPracticeResponsiveScreen(),
    sandboxError: (_) => const SandboxErrorResponsiveScreen(),
    guidedChecklistPractice: (_) => const GuidedChecklistResponsiveScreen(),
    practiceComplete: (_) => const PracticeCompleteResponsiveScreen(),
    guidedWebHelp: (_) => const GuidedWebHelpResponsiveScreen(),
    assistAnalysis: (_) => const GuidedHelpAssistAnalysisResponsiveScreen(),
    liveHelper: (_) => const LiveHelperResponsiveScreen(),
    help: (_) => const HelpResponsiveScreen(),
    profile: (_) => const ProfileResponsiveScreen(),
    riskConfirmation: (_) => const RiskConfirmationResponsiveScreen(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final builder = routes[settings.name];
    if (builder == null) {
      return null;
    }

    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
      pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    );
  }
}

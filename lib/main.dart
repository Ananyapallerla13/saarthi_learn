import 'package:flutter/material.dart';

import 'routes/app_routes.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  await appState.load();
  runApp(SaarthiLearnApp(appState: appState));
}

class SaarthiLearnApp extends StatelessWidget {
  const SaarthiLearnApp({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      appState: appState,
      child: MaterialApp(
        title: 'Saarthi Learn',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: const Color.fromARGB(255, 18, 32, 47),
        ),
        initialRoute: appState.onboardingCompleted
            ? AppRoutes.home
            : AppRoutes.language,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'data/app_state.dart';
import 'routing/router.dart';

void main() async {
  // is needed to set up Flutter's internal bindings (like the scheduler and platform channels) before any platform-specific or async operations are started. These bindings are crucial for Flutter to properly interact with native code, handle asynchronous operations, and manage the widget tree.
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  await appState.initialize();

  runApp(
    // use MultiProvider and split the AppState into parts if it grows
    // or even better use repository pattern
    ChangeNotifierProvider(
      create: (context) => appState,
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<AppState>();
    return MaterialApp.router(
      restorationScopeId: 'app',
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [Locale('en'), Locale('de')],
      theme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF0000FF), 
          brightness: appState.isDarkMode() ? Brightness.dark : Brightness.light,
          dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
        ),
      ),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}

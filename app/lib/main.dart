import 'package:alltagsplaner/navigation.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'repositories/task_repository.dart';
import 'states/task_state.dart';
import 'repositories/group_repository.dart';
import 'states/group_state.dart';
import 'states/settings_state.dart';
import 'firebase_options.dart';
import 'services/firestore_service.dart';
import 'repositories/user_repository.dart';
import 'states/user_state.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 🔥 NUR auf Android/iOS, nicht im Web
  if (!kIsWeb) {
    await NotificationService.initialize();
  }

  final settingsState = SettingsState();
  await settingsState.loadSettings();

  runApp(
    MultiProvider(
      providers: [
        Provider<FirestoreService>(
          create: (_) => FirestoreService(),
        ),
        Provider<TaskRepository>(
          create: (context) => TaskRepository(
            firestoreService: context.read<FirestoreService>(),
          ),
        ),
        ChangeNotifierProvider<TaskState>(
          create: (context) => TaskState(
            taskRepository: context.read<TaskRepository>(),
          ),
        ),
        Provider<GroupRepository>(
          create: (context) => GroupRepository(
            firestoreService: context.read<FirestoreService>(),
          ),
        ),
        ChangeNotifierProvider<GroupState>(
          create: (context) => GroupState(
            groupRepository: context.read<GroupRepository>(),
          )..loadGroup(),
        ),
        ChangeNotifierProvider<SettingsState>.value(
          value: settingsState,
        ),
        Provider<UserRepository>(
          create: (context) => UserRepository(
            firestoreService: context.read<FirestoreService>(),
          ),
        ),
        ChangeNotifierProvider<UserState>(
          create: (context) => UserState(
            userRepository: context.read<UserRepository>(),
          )..loadSavedUser(),
        ),
      ],
      child: const AlltagsplanerApp(),
    ),
  );
}

class AlltagsplanerApp extends StatelessWidget {
  const AlltagsplanerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsState = context.watch<SettingsState>();

    // 🔥 NUR auf Android/iOS, nicht im Web
    if (!kIsWeb) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scheduleDailyReminder(context);
      });
    }

    return MaterialApp(
      title: 'WG-Planner',
      debugShowCheckedModeBanner: false,
      locale: settingsState.locale,
      supportedLocales: const [
        Locale('de'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2F6F6B),
        ),
      ),
      home: const MainNavigation(),
    );
  }

  void _scheduleDailyReminder(BuildContext context) {
    try {
      final taskState = context.read<TaskState>();
      final userState = context.read<UserState>();
      
      if (userState.user != null) {
        NotificationService.scheduleDailyTasksReminder(
          taskState: taskState,
          userState: userState,
        );
      }
    } catch (e) {
      debugPrint('Fehler beim Planen der Benachrichtigung: $e');
    }
  }
}
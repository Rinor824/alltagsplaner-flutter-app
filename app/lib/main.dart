import 'package:alltagsplaner/navigation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'repositories/group_repository.dart';
import 'repositories/task_repository.dart';
import 'repositories/user_repository.dart';
import 'services/firestore_service.dart';
import 'services/notification_service.dart';
import 'states/group_state.dart';
import 'states/settings_state.dart';
import 'states/task_state.dart';
import 'states/user_state.dart';

bool get supportsNotifications {
  if (kIsWeb) {
    return false;
  }

  return defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final settingsState = SettingsState();
  await settingsState.loadSettings();

  /*
   * Vor runApp gibt es noch keinen BuildContext mit AppLocalizations.
   * Deshalb laden wir die Übersetzungen direkt über den Delegate.
   */
  if (supportsNotifications) {
    final l10n = await AppLocalizations.delegate.load(
      settingsState.locale ?? const Locale('de'),
    );

    await NotificationService.initialize(
      l10n: l10n,
    );
  }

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
      home: const NotificationBootstrap(),
    );
  }
}

class NotificationBootstrap extends StatefulWidget {
  const NotificationBootstrap({super.key});

  @override
  State<NotificationBootstrap> createState() =>
      _NotificationBootstrapState();
}

class _NotificationBootstrapState extends State<NotificationBootstrap> {
  String? _lastScheduleKey;

  @override
  Widget build(BuildContext context) {
    final userState = context.watch<UserState>();
    final taskState = context.watch<TaskState>();
    final l10n = AppLocalizations.of(context)!;

    final currentUser = userState.user;

    /*
     * Der Schlüssel ändert sich, wenn sich Benutzer, Sprache oder Aufgaben
     * ändern. Dadurch wird die Erinnerung aktualisiert, aber nicht bei jedem
     * beliebigen Build erneut geplant.
     */
    final scheduleKey = [
      currentUser?.id ?? '',
      Localizations.localeOf(context).languageCode,
      taskState.tasks.length,
      taskState.tasks.where((task) => task.isCompleted).length,
    ].join('|');

    if (supportsNotifications &&
        currentUser != null &&
        scheduleKey != _lastScheduleKey) {
      _lastScheduleKey = scheduleKey;

      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted) {
          return;
        }

        try {
          await NotificationService.scheduleDailyTasksReminder(
            taskState: context.read<TaskState>(),
            userState: context.read<UserState>(),
            l10n: l10n,
          );
        } catch (error) {
          debugPrint(
            'Failed to schedule daily notification: $error',
          );
        }
      });
    }

    return const MainNavigation();
  }
}
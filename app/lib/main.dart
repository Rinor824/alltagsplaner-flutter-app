import 'package:alltagsplaner/navigation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'repositories/task_repository.dart';
import 'states/task_state.dart';
import 'repositories/group_repository.dart';
import 'states/group_state.dart';
import 'firebase_options.dart';
import 'services/firestore_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        Provider<FirestoreService>(
          create: (_) => FirestoreService(),
          ),
        Provider<TaskRepository>(
          create: (_) => TaskRepository(),
        ),
        ChangeNotifierProvider<TaskState>(
          create: (context) => TaskState(taskRepository: context.read<TaskRepository>()),
        ),
        Provider<GroupRepository>(create: (_) => GroupRepository()),
        ChangeNotifierProvider<GroupState>(
          create: (context) => GroupState(
          groupRepository: context.read<GroupRepository>(),
      ),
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
    return MaterialApp(
      title: 'FairTask',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2F6F6B),
        ),
      ),
      home: const MainNavigation(),
    );
  }
}
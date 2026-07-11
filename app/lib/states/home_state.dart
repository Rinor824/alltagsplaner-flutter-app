import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../core/date_utils.dart';
import '../l10n/app_localizations.dart';
import '../models/task.dart';
import '../states/task_state.dart';
import '../states/user_state.dart';
import '../widgets/date_selector.dart';
import '../widgets/home_task_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeState();
}

class HomeState extends State<HomeScreen> {
  DateTime _selectedDate = DateTime.now();

  void _changeSelectedDate(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  void _goToPreviousDay() {
    setState(() {
      _selectedDate = _selectedDate.subtract(
        const Duration(days: 1),
      );
    });
  }

  void _goToNextDay() {
    setState(() {
      _selectedDate = _selectedDate.add(
        const Duration(days: 1),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentUser = context.watch<UserState>().user;
    final taskState = context.watch<TaskState>();

    final List<Task> selectedTasks = currentUser == null
        ? []
        : taskState.tasksForUserAndDate(
            userId: currentUser.id,
            date: _selectedDate,
          );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: AppSpacing.l,
            ),
            DateSelector(
              selectedDate: _selectedDate,
              onDateSelected: _changeSelectedDate,
              onPreviousDay: _goToPreviousDay,
              onNextDay: _goToNextDay,
            ),
            const SizedBox(
              height: AppSpacing.m,
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                color: AppColors.surface,
                padding: const EdgeInsets.all(
                  AppSpacing.m,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${l10n.taskAt} '
                      '${AppDateUtils.formatDayMonth(_selectedDate)}:',
                      style: AppTextStyles.sectionTitle,
                    ),
                    const SizedBox(
                      height: AppSpacing.s,
                    ),
                    Expanded(
                      child: HomeTaskList(
                        tasks: selectedTasks,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
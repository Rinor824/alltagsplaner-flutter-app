import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../core/date_utils.dart';
import '../states/task_state.dart';
import '../widgets/date_selector.dart';
import '../widgets/home_task_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime _selectedDate = DateTime.now();

  void _changeSelectedDate(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final selectedTasks =
        context.watch<TaskState>().tasksForDate(_selectedDate);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.l),

            DateSelector(
              selectedDate: _selectedDate,
              onDateSelected: _changeSelectedDate,
            ),

            const SizedBox(height: AppSpacing.m),

            Expanded(
              child: Container(
                width: double.infinity,
                color: AppColors.surface,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.m),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${l10n.taskAt} ${AppDateUtils.formatDayMonth(_selectedDate)}:',
                        style: AppTextStyles.sectionTitle,
                      ),
                      const SizedBox(height: AppSpacing.s),
                      Expanded(
                        child: HomeTaskList(tasks: selectedTasks),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
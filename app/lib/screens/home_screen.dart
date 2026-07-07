import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../states/task_state.dart';
import '../core/date_utils.dart';
import '../widgets/home_task_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final todayTasks = context.watch<TaskState>().todaysTasks;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.l),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  DateBox(
                    dayLabel: 'Gestern',
                    date: AppDateUtils.formatDayMonth(
                      today.subtract(const Duration(days: 1)),
                    ),
                    onTap: () {},
                  ),
                  DateBox(
                    dayLabel: 'Heute',
                    date: AppDateUtils.formatDayMonth(today),
                    isSelected: true,
                    onTap: () {},
                  ),
                  DateBox(
                    dayLabel: 'Morgen',
                    date: AppDateUtils.formatDayMonth(
                      today.add(const Duration(days: 1)),
                    ),
                    onTap: () {},
                  ),
                ],
              ),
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
                        'Heutige Aufgaben:',
                        style: AppTextStyles.sectionTitle,
                      ),
                      const SizedBox(height: AppSpacing.s),
                      Expanded(
                        child: HomeTaskList(tasks: todayTasks),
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

class DateBox extends StatelessWidget {
  final String dayLabel;
  final String date;
  final bool isSelected;
  final VoidCallback onTap;

  const DateBox({
    super.key,
    required this.dayLabel,
    required this.date,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 58,
        height: 58,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight : AppColors.surface,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(dayLabel, style: AppTextStyles.small),
            const SizedBox(height: 4),
            Text(date, style: AppTextStyles.small),
          ],
        ),
      ),
    );
  }
}
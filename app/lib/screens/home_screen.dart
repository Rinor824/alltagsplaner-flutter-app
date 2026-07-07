import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../core/date_utils.dart';
import '../states/task_state.dart';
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

  String _dayLabel(DateTime date) {
    if (AppDateUtils.isSameDay(date, DateTime.now())) {
      return 'Heute';
    }

    const weekdays = ['MO', 'DI', 'MI', 'DO', 'FR', 'SA', 'SO'];
    return weekdays[date.weekday - 1];
  }

  @override
  Widget build(BuildContext context) {
    final previousDate = _selectedDate.subtract(const Duration(days: 1));
    final nextDate = _selectedDate.add(const Duration(days: 1));

    final selectedTasks =
        context.watch<TaskState>().tasksForDate(_selectedDate);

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
                    dayLabel: _dayLabel(previousDate),
                    date: AppDateUtils.formatDayMonth(previousDate),
                    onTap: () => _changeSelectedDate(previousDate),
                  ),
                  DateBox(
                    dayLabel: _dayLabel(_selectedDate),
                    date: AppDateUtils.formatDayMonth(_selectedDate),
                    isSelected: true,
                    onTap: () {},
                  ),
                  DateBox(
                    dayLabel: _dayLabel(nextDate),
                    date: AppDateUtils.formatDayMonth(nextDate),
                    onTap: () => _changeSelectedDate(nextDate),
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
                        'Aufgaben am ${AppDateUtils.formatDayMonth(_selectedDate)}:',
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
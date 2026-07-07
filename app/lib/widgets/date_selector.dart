import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../core/date_utils.dart';
import 'date_box.dart';

class DateSelector extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  const DateSelector({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  String _dayLabel(DateTime date) {
    if (AppDateUtils.isSameDay(date, DateTime.now())) {
      return 'Heute';
    }

    const weekdays = ['MO', 'DI', 'MI', 'DO', 'FR', 'SA', 'SO'];
    return weekdays[date.weekday - 1];
  }

  @override
  Widget build(BuildContext context) {
    final previousDate = selectedDate.subtract(const Duration(days: 1));
    final nextDate = selectedDate.add(const Duration(days: 1));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          DateBox(
            dayLabel: _dayLabel(previousDate),
            date: AppDateUtils.formatDayMonth(previousDate),
            onTap: () => onDateSelected(previousDate),
          ),
          DateBox(
            dayLabel: _dayLabel(selectedDate),
            date: AppDateUtils.formatDayMonth(selectedDate),
            isSelected: true,
            onTap: () => onDateSelected(selectedDate),
          ),
          DateBox(
            dayLabel: _dayLabel(nextDate),
            date: AppDateUtils.formatDayMonth(nextDate),
            onTap: () => onDateSelected(nextDate),
          ),
        ],
      ),
    );
  }
}
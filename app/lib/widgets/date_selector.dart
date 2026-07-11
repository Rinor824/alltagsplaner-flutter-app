import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../core/date_utils.dart';
import '../l10n/app_localizations.dart';
import 'date_box.dart';

class DateSelector extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final VoidCallback onPreviousDay;
  final VoidCallback onNextDay;

  const DateSelector({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    required this.onPreviousDay,
    required this.onNextDay,
  });

  String _dayLabel(BuildContext context, DateTime date) {
    final l10n = AppLocalizations.of(context)!;

    if (AppDateUtils.isSameDay(date, DateTime.now())) {
      return l10n.today;
    }

    switch (date.weekday) {
      case DateTime.monday:
        return l10n.monday;
      case DateTime.tuesday:
        return l10n.tuesday;
      case DateTime.wednesday:
        return l10n.wednesday;
      case DateTime.thursday:
        return l10n.thursday;
      case DateTime.friday:
        return l10n.friday;
      case DateTime.saturday:
        return l10n.saturday;
      case DateTime.sunday:
        return l10n.sunday;
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final previousDate = selectedDate.subtract(
      const Duration(days: 1),
    );

    final nextDate = selectedDate.add(
      const Duration(days: 1),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onPreviousDay,
            icon: const Icon(
              Icons.chevron_left,
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                DateBox(
                  dayLabel: _dayLabel(context, previousDate),
                  date: AppDateUtils.formatDayMonth(previousDate),
                  onTap: () => onDateSelected(previousDate),
                ),
                DateBox(
                  dayLabel: _dayLabel(context, selectedDate),
                  date: AppDateUtils.formatDayMonth(selectedDate),
                  isSelected: true,
                  onTap: () => onDateSelected(selectedDate),
                ),
                DateBox(
                  dayLabel: _dayLabel(context, nextDate),
                  date: AppDateUtils.formatDayMonth(nextDate),
                  onTap: () => onDateSelected(nextDate),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onNextDay,
            icon: const Icon(
              Icons.chevron_right,
            ),
          ),
        ],
      ),
    );
  }
}
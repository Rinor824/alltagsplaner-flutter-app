import 'package:flutter/material.dart';

import '../core/app_theme.dart';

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
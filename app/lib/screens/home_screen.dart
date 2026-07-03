import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../screens/task_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.l),

            //Titel
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  DateBox(dayLabel: 'MO', date: '03.06', onTap: () {}),
                  DateBox(dayLabel: 'Heute', date: '04.06', onTap: () {}),
                  DateBox(dayLabel: 'MI', date: '05.06', onTap: () {}),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.m),

            //Trennbereich / Inhalt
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

                      SizedBox(height: AppSpacing.s),

                      TaskCard(
                        title: 'WG: Miete überweisen',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Task(),
                            ),
                          );
                        },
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

class TaskCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const TaskCard({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 36,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
        decoration: BoxDecoration(
          color: AppColors.background,
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Expanded(child: Text(title, style: AppTextStyles.body)),
            const Icon(Icons.chevron_right, size: 20),
          ],
        ),
      ),
    );
  }
}

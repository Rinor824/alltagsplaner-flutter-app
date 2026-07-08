import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Aufgabe',
          style: AppTextStyles.sectionTitle,
        ),
      ),
      backgroundColor: AppColors.background,

      body: ListView(
        children: [
          ListTile(
            leading: const Text(
              "Beschreibung:",
              style: AppTextStyles.cardTitle,
            ),
            trailing: Text(
              "Die Miete an den Vermieter überweisen",
              style: AppTextStyles.body,
            ),
          ),
          ListTile(
            leading: const Text(
              "Deadline:",
              style: AppTextStyles.cardTitle,
            ),
            trailing: Text(
              "02.06.2026",
              style: AppTextStyles.body,
            ),
          ),
          ListTile(
            leading: const Text(
              "Punkte:",
              style: AppTextStyles.cardTitle,
            ),
            trailing: Text(
              "4",
              style: AppTextStyles.body,
            ),
          ),
          ListTile(
            leading: const Text(
              "Häufigkeit",
              style: AppTextStyles.cardTitle,
            ),
            trailing: Text(
              "Einmal im Monat",
              style: AppTextStyles.body,
            ),
          ),
          ListTile(
            leading: const Text(
              "Zuständigkeit:",
              style: AppTextStyles.cardTitle,
            ),
            trailing: Text(
              "Mark",
              style: AppTextStyles.body,
            ),
          ),
          ListTile(
            trailing: IconButton(
              icon: Icon(
                Icons.circle,
                color: AppColors.success,
                size: 40,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
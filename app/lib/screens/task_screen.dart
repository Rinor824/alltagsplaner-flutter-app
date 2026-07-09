import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'l10n.task',
          style: AppTextStyles.sectionTitle,
        ),
      ),
      backgroundColor: AppColors.background,

      body: ListView(
        children: [
          ListTile(
            leading: Text(
              '${l10n.description}:',
              style: AppTextStyles.cardTitle,
            ),
            trailing: Text(
              "Die Miete an den Vermieter überweisen",
              style: AppTextStyles.body,
            ),
          ),
          ListTile(
            leading: Text(
              '${l10n.deadline}:',
              style: AppTextStyles.cardTitle,
            ),
            trailing: Text(
              "02.06.2026",
              style: AppTextStyles.body,
            ),
          ),
          ListTile(
            leading: Text(
              '${l10n.points}:',
              style: AppTextStyles.cardTitle,
            ),
            trailing: Text(
              "4",
              style: AppTextStyles.body,
            ),
          ),
          ListTile(
            leading: Text(
              l10n.frequency,
              style: AppTextStyles.cardTitle,
            ),
            trailing: Text(
              "Einmal im Monat",
              style: AppTextStyles.body,
            ),
          ),
          ListTile(
            leading: Text(
              '${l10n.responsibility}:',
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
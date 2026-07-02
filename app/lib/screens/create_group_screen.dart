import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class CreateGroupScreen extends StatelessWidget {
  const CreateGroupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F8F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Neue Gruppe',
          style: AppTextStyles.sectionTitle,
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: AppColors.border, height: 1.0),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRow('Gruppenname:', const TextField(
                  decoration: InputDecoration(
                    hintText: 'Name',
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 0.5),
                    ),
                  ),
                )),
                const SizedBox(height: 40),
                _buildRow('Mitglieder:', Row(
                  children: [
                    // Hier ist der hinzugefügte Plus-Button
                    InkWell(
                      onTap: () {
                        // Später: Dialog öffnen, um Mitglieder hinzuzufügen
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.add, color: Colors.blue),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text('Mitglied hinzufügen', style: TextStyle(color: Colors.grey)),
                  ],
                )),
                const SizedBox(height: 100),
              ],
            ),
          ),
          // Die zwei Buttons unten rechts
          Positioned(
            bottom: 24,
            right: 24,
            child: Row(
              children: [
                FloatingActionButton(
                  heroTag: 'cancelGroup',
                  onPressed: () {},
                  backgroundColor: Colors.red[400],
                  elevation: 0,
                  child: const Icon(Icons.close, color: Colors.black),
                ),
                const SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'saveGroup',
                  onPressed: () {},
                  backgroundColor: AppColors.success,
                  elevation: 0,
                  child: const Icon(Icons.check, color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, Widget child) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
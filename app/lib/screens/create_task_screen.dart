import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class CreateTaskScreen extends StatelessWidget {
  const CreateTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Neue Aufgabe',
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
              children: [
                _buildRow('Name:', const TextField(
                  decoration: InputDecoration(
                    hintText: 'Name',
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 0.5),
                    ),
                  ),
                )),
                const SizedBox(height: 24),
                _buildRow('Beschreibung:', const TextField(
                  decoration: InputDecoration(
                    hintText: 'Beschreibung',
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 0.5),
                    ),
                  ),
                )),
                const SizedBox(height: 32),
                _buildRow('Deadline:', Row(
                  children: [
                    _buildPill('Apr 1, 2025', false),
                    const SizedBox(width: AppSpacing.s),
                    _buildPill('9:41 AM', false),
                  ],
                )),
                const SizedBox(height: 32),
                _buildRow('Punkte:', Row(
                  children: [
                    _buildCirclePoint('2', AppColors.success),
                    const SizedBox(width: 16),
                    _buildCirclePoint('4', AppColors.warning),
                    const SizedBox(width: 16),
                    _buildCirclePoint('8', Colors.red[400]!),
                  ],
                )),
                const SizedBox(height: 32),
                _buildRow('Häufigkeit:', Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildPill('nur einmal', true),
                    _buildPill('jeden Tag', true),
                    _buildPill('wöchentlich', true),
                  ],
                )),
                const SizedBox(height: 32),
                _buildRow('Zuständigkeit:', Row(
                  children: [
                    const Icon(Icons.account_circle_outlined, color: Colors.black54),
                    const SizedBox(width: 8),
                    const Text('Personen', style: TextStyle(fontSize: 16)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.keyboard_arrow_down, size: 20),
                    )
                  ],
                )),
                const SizedBox(height: 100), // Platz für die Buttons unten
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
                  heroTag: 'cancelTask',
                  onPressed: () {},
                  backgroundColor: Colors.red[400],
                  elevation: 0,
                  child: const Icon(Icons.close, color: Colors.black),
                ),
                const SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'saveTask',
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

  // Hilfs-Widget für die Zeilen (Label links, Inhalt rechts)
  Widget _buildRow(String label, Widget child) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: AppTextStyles.cardTitle,
          ),
        ),
        Expanded(child: child),
      ],
    );
  }

  Widget _buildPill(String text, bool isPrimary) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l, vertical: AppSpacing.s),
      decoration: BoxDecoration(
        // Nutzt euer helles Grün (primaryLight) oder ein helles Grau aus dem Theme
        color: isPrimary ? AppColors.primaryLight : AppColors.surface,
        border: Border.all(color: isPrimary ? AppColors.primary : AppColors.border),
        borderRadius: BorderRadius.circular(AppRadius.round),
      ),
      child: Text(
        text, 
        style: TextStyle(
          fontSize: 14, 
          // Euer primaryDark für akzentuierte Pillen, sonst normaler Text
          color: isPrimary ? AppColors.primaryDark : AppColors.textPrimary,
        )
      ),
    );
  }

  // Hilfs-Widget für die Punkte-Kreise
  Widget _buildCirclePoint(String text, Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
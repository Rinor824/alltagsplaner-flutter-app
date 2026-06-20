import 'package:flutter/material.dart';

class CreateTaskScreen extends StatelessWidget {
  const CreateTaskScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8), // Helles Grau aus Figma
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F8F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Neue Aufgabe',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: Colors.grey[300], height: 1.0),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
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
                    _buildGrayPill('Apr 1, 2025'),
                    const SizedBox(width: 8),
                    _buildGrayPill('9:41 AM'),
                  ],
                )),
                const SizedBox(height: 32),
                _buildRow('Punkte:', Row(
                  children: [
                    _buildCirclePoint('2', Colors.green),
                    const SizedBox(width: 16),
                    _buildCirclePoint('4', Colors.amber),
                    const SizedBox(width: 16),
                    _buildCirclePoint('8', Colors.red),
                  ],
                )),
                const SizedBox(height: 32),
                _buildRow('Häufigkeit:', Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildPurplePill('nur einmal'),
                    _buildPurplePill('jeden Tag'),
                    _buildPurplePill('wöchentlich'),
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
                  backgroundColor: Colors.green[400],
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
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }

  // Hilfs-Widget für graue Datum-Pillen
  Widget _buildGrayPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(fontSize: 14)),
    );
  }

  // Hilfs-Widget für die lila Häufigkeits-Pillen
  Widget _buildPurplePill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.purple[100]?.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12, color: Colors.black87)),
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
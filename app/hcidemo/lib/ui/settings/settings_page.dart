import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/app_state.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    final appState = context.read<AppState>();
    appState.updateSettings(_nameController.text, appState.getSettings().isDarkMode);
    // Always dispose the controller to avoid memory leaks
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    _nameController.text = appState.getSettings().name;
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Settings')),
        body: ListView(
          children: [
            ListTile(
              title: Text('Dark Mode'),
              trailing: Switch(
                value: appState.getSettings().isDarkMode,
                onChanged: (value) {
                  appState.updateSettings(appState.getSettings().name, value);
                },
              ),
            ),
            ListTile(
              title: const Text('Name'),
              // Replace the trailing Text with a TextField to allow name input
              trailing: SizedBox(
                width: 150, // Set a fixed width for the TextField
                child: TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    hintText: 'Enter your name',
                  ),
                ),
              ),
            ),
            const Spacer(),
            AboutListTile(
              icon: const Icon(Icons.info),
              applicationName: 'My Awesome App',
              applicationVersion: '1.0.0',
              applicationIcon: const Icon(Icons.apps),
              aboutBoxChildren: <Widget>[
                const Text('This app is designed to provide great features.'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

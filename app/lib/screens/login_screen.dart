import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../states/user_state.dart';
import '../models/app_user.dart';
import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _nameController = TextEditingController();

  @override
  void dispose(){
    _nameController.dispose();
    super.dispose();
  }

  void _saveLogin() {
    final l10n = AppLocalizations.of(context)!;
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.loginNameRequired)),
      );
      return;
    }

    final newUser = AppUser(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
    );

    context.read<UserState>().createUser(newUser);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _nameController,
                decoration: InputDecoration(hintText: l10n.loginNameHint),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _saveLogin,
                child: Text(l10n.login),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
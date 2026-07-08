import'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import'../core/app_theme.dart';
import '../states/settings_state.dart';

class Settings extends StatelessWidget {
  const Settings ({super.key});

    @override
    Widget build(BuildContext context) {
      final l10n = AppLocalizations.of(context)!;
      final settingsState = context.watch<SettingsState>();

      final currentLanguage = settingsState.locale?.languageCode == 'en'
        ? l10n.english
        : l10n.german;

      return Scaffold(
        appBar: AppBar(title: Text(l10n.settings, style: AppTextStyles.sectionTitle)),
        backgroundColor: AppColors.background,
        body: ListView(
          children: [
            ListTile(
              title: Text( l10n.language, style: AppTextStyles.cardTitle),
              leading: IconButton(
                icon: Icon(Icons.arrow_right, color:AppColors.grey),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Sprachaenderung()),
                  );                },
              ),
              trailing: Text(currentLanguage, style: AppTextStyles.body),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Sprachaenderung()),
                  );
              },
            ),
            ListTile(
              title: const Text('Darstellung', style: AppTextStyles.cardTitle),
              leading: IconButton(
                icon: Icon(Icons.arrow_right, color:AppColors.grey),
                onPressed:(){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Sprachaenderung()),
                  );                }
              ),
              trailing: Text('Hell', style: AppTextStyles.body),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Darstellungaendern()),
                  );
              },
            )
          ]
        ),
      ); 
    }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: GlobalKey<NavigatorState>(),
      initialRoute: '/',
      onGenerateRoute: (RouteSettings settings) {
        Widget page;
        switch(settings.name) {
          case '/':
          page = const Settings();
          break;
          case '/sprache':
          page = const Sprachaenderung();
          break;
          default:
          page = const Darstellungaendern();
        }
        return MaterialPageRoute(builder: (_) => page, settings: settings);
      },
    );
  }
}

class Sprachaenderung extends StatelessWidget {
  const Sprachaenderung({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settingsState = context.watch<SettingsState>();
    final currentLanguageCode = settingsState.locale?.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.language,
          style: AppTextStyles.sectionTitle,
        ),
      ),
      backgroundColor: AppColors.background,
      body: ListView(
        children: [
          ListTile(
            title: Text(
              l10n.german,
              style: AppTextStyles.body,
            ),
            trailing: currentLanguageCode == 'de' || currentLanguageCode == null
                ? const Icon(Icons.check)
                : null,
            onTap: () async {
              await context.read<SettingsState>().changeLanguage('de');

              if (context.mounted) {
                Navigator.pop(context);
              }
            },
          ),
          ListTile(
            title: Text(
              l10n.english,
              style: AppTextStyles.body,
            ),
            trailing: currentLanguageCode == 'en'
                ? const Icon(Icons.check)
                : null,
            onTap: () async {
              await context.read<SettingsState>().changeLanguage('en');

              if (context.mounted) {
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }
}

class Darstellungaendern extends StatelessWidget {
  const Darstellungaendern ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Darstellung', style: AppTextStyles.sectionTitle)),
        backgroundColor: AppColors.background,
         body: ListView(
          children: [
            ListTile(
              leading: const Text('Hell', style: AppTextStyles.body),
                onTap: () {
                Navigator.pop(context);
                },
            ),
          ListTile(
              leading: const Text('Dunkel', style: AppTextStyles.body),
              onTap: () {
                Navigator.pop(context);
                },
            )
          ]
         )
    );
  }
}
import'package:flutter/material.dart';
import'../core/app_theme.dart';

class Settings extends StatelessWidget {
  const Settings ({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: Text('Einstellungen', style: AppTextStyles.sectionTitle)),
        backgroundColor: AppColors.background,
        body: ListView(
          children: [
            ListTile(
              title: const Text('Sprache', style: AppTextStyles.cardTitle),
              leading: IconButton(
                icon: Icon(Icons.arrow_right, color:AppColors.grey),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Sprachaenderung()),
                  );                },
              ),
              trailing: Text('Deutsch', style: AppTextStyles.body),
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
  const Sprachaenderung ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Sprache', style: AppTextStyles.sectionTitle)),
        backgroundColor: AppColors.background,
         body: ListView(
          children: [
            ListTile(
              leading: const Text('Deutsch', style: AppTextStyles.body),
              onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );  
              },
            ),
          ]
         )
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
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );  
              },
            ),
          ListTile(
              leading: const Text('Dunkel', style: AppTextStyles.body),
              onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );  
              },
            )
          ]
         )
    );
  }
}
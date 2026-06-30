import'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import'../core/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen ({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: Text('Einstellungen', style: AppTextStyles.sectionTitle)),
        backgroundColor: AppColors.background,
        body: ListView(
          children: [
            ListTile(
              title: const Text('Sprache', style: AppTextStyles.cardTitle),
              trailing: Text('Deutsch', style: AppTextStyles.body),
              leading: IconButton(
                icon: Icon(Icons.arrow_drop_down, color:AppColors.grey), 
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Sprachaenderung()),
                  );
                },
              )
            ),
            ListTile(
              title: const Text('Darstellung', style: AppTextStyles.cardTitle),
              trailing: Text('Hell', style: AppTextStyles.body),
              leading: IconButton(
                icon: Icon(Icons.arrow_drop_down, color:AppColors.grey),
                onPressed:(){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Darstellungaendern()),
                  );
                }
              )
            )
          ]
        )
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
              title: const Text('Deutsch', style: AppTextStyles.body),
              leading: IconButton(
                icon: Icon(Icons.circle, color: AppColors.textSecondary),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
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
              title: const Text('Hell', style: AppTextStyles.body),
              leading: IconButton(
                icon: Icon(Icons.circle, color: AppColors.textSecondary),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
            ),
          ListTile(
              title: const Text('Dunkel', style: AppTextStyles.body),
              leading: IconButton(
                icon: Icon(Icons.circle, color: AppColors.textSecondary),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
            )
          ]
         )
    );
  }
}
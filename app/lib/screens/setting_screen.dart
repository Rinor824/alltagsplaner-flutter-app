import "package:flutter/material.dart";

// 1. Die Haupt-Einstiegsfunktion (main), damit der Screen alleine starten kann
void main() {
  runApp(const MyApp());
}

// 2. Das App-Grundgerüst (MaterialApp)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, 
      home: CreateSettings(),           
    );
  }
}

class CreateSettings extends StatelessWidget {
  const CreateSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 222, 222, 222),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 222, 222, 222),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Einstellungen',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        children: const [
          // Erste Zeile: Darstellung
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              'Sprache',
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),
            trailing: Text(
              'Deutsch',
              style: TextStyle(color: Colors.black, fontSize: 16),
            ),
          leading: IconButton(
          icon: Icon(Icons.arrow_drop_down, color: Colors.grey),
          onPressed: AboutListTile.new,
          alignment: Alignment.centerRight,
        ),
          ),
          
          Divider(color: Colors.grey), // Trennlinie
          
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              'Darstellung',
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),
            trailing: Text(
              'Hell',
              style: TextStyle(color: Colors.black, fontSize: 16),
            ),
          leading: IconButton(
          icon: Icon(Icons.arrow_drop_down, color: Colors.grey),
          onPressed: AboutListTile.new,
          alignment: Alignment.centerRight,
        ),
          ),
        ],
      ),

bottomNavigationBar: Container(
  color: const Color.fromARGB(255, 222, 222, 222), 
  padding: const EdgeInsets.symmetric(vertical: 20),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [

      GestureDetector(
        onTap: () {
          print("Home");
        },
        child: const Text(
          'Home',
          style: TextStyle(
            color: Colors.black, 
            fontSize: 25, 
            decoration: TextDecoration.none,
          ),
        ),
      ),

      GestureDetector(
        onTap: () {
          print("Gruppen");
        },
        child: const Text(
          'Gruppen',
          style: TextStyle(
            color: Colors.black, 
            fontSize: 25, 
            decoration: TextDecoration.none,
          ),
        ),
      ),

      GestureDetector(
        onTap: () {
          print("Einstellungen");
        },
        child: const Text(
          'Einstellungen',
          style: TextStyle(
            color: Colors.black, 
            fontSize: 25, 
            decoration: TextDecoration.none,
          ),
        ),
      ),
    ],
  ),
),
    );
  }
}
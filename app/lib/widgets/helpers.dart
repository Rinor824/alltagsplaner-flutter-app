import 'package:flutter/material.dart';

// ========================================================================
// HELPER: AVATAR FARBE
// ========================================================================
Color getAvatarColor(String name) {
  final List<Color> colors = [
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.deepPurple,
    Colors.indigo,
    Colors.blue,
    Colors.lightBlue,
    Colors.cyan,
    Colors.teal,
    Colors.green,
    Colors.lightGreen,
    Colors.lime,
    Colors.yellow,
    Colors.amber,
    Colors.orange,
    Colors.deepOrange,
    Colors.brown,
    Colors.grey,
    Colors.blueGrey,
  ];

  int hash = 0;
  for (int i = 0; i < name.length; i++) {
    hash = name.codeUnitAt(i) + ((hash << 5) - hash);
  }
  final int index = hash.abs() % colors.length;
  return colors[index];
}

// ========================================================================
// HELPER: ERSTE 2 BUCHSTABEN
// ========================================================================
String getInitials(String name) {
  if (name.isEmpty) return '?';
  if (name.length >= 2) {
    return name.substring(0, 2).toUpperCase();
  }
  return name.toUpperCase();
}
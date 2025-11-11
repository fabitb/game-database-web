import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:game_database_web/constants/kjg_colors.dart';
import 'package:game_database_web/screens/game_list_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: GameDatabaseApp(),
    ),
  );
}

class GameDatabaseApp extends StatelessWidget {
  const GameDatabaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KjG Spiele-Datenbank',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: KjGColors.kjgLightBlue),
        useMaterial3: true,
        fontFamily: 'SeccaKjG',
      ),
      debugShowCheckedModeBanner: false,
      home: const GameListScreen(),
    );
  }
}

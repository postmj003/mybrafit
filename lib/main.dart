import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'state/app_state.dart';
import 'state/favorite_state.dart';
import 'router/router.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => FavoriteState()),
      ],
      child: const MyBraFitApp(),
    ),
  );
}

class MyBraFitApp extends StatelessWidget {
  const MyBraFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '마이 브라 핏',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF06292), // Pink 300
          primary: const Color(0xFFE91E63), // Pink
          secondary: const Color(0xFFF48FB1), // Pink 200
          surface: Colors.white,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      routerConfig: appRouter,
    );
  }
}

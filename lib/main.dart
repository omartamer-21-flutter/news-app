import 'package:flutter/material.dart';
import 'package:news_app/presentaion/home/home_screen.dart';
import 'package:provider/provider.dart';

import 'core/providers/theme_provider.dart';
import 'core/resources/app_const/app_routes.dart';
import 'core/resources/app_const/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'News App',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.getTheme,
      routes: {
        AppRoutes.HomeScreen: (_) => HomeScreen(),
      },
      initialRoute: AppRoutes.HomeScreen,
    );
  }
}

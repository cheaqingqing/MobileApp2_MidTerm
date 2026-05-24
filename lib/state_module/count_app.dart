import 'package:flutter/material.dart';
import 'package:mid_term/state_module/main_screen.dart';
import 'package:mid_term/state_module/theme_logic.dart';
import 'package:provider/provider.dart';

class CountApp extends StatelessWidget {
  const CountApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeLogic>(
      builder: (context, theme, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: theme.dark ? ThemeMode.dark : ThemeMode.light,
          home: const MainScreen(),
        );
      },
    );
  }
}

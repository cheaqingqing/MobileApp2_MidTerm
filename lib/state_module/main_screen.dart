import 'package:flutter/material.dart';
import 'package:mid_term/state_module/home_screen.dart';
import 'package:mid_term/state_module/search_screen.dart';
import 'package:mid_term/state_module/settings_screen.dart';
import 'package:mid_term/state_module/theme_logic.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeLogic>().dark;
    const primaryColor = Color(0xFF2D91CA);

    return PersistentTabView(
        tabs: [
          PersistentTabConfig(
              screen: HomeScreen(),
              item: ItemConfig(
                  icon: Icon(Icons.home),
                activeForegroundColor: primaryColor,
              )
          ),
          PersistentTabConfig(
              screen: SearchScreen(),
              item: ItemConfig(
                  icon: Icon(Icons.search),
                activeForegroundColor: primaryColor,
              )
          ),
          PersistentTabConfig(
              screen: SettingsScreen(),
              item: ItemConfig(
                  icon: Icon(Icons.settings),
                activeForegroundColor: primaryColor,
              )
          )
        ],
        navBarBuilder: (navBarConfig) {
          return Style1BottomNavBar(
            navBarConfig: navBarConfig,
            navBarDecoration: NavBarDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            ),
          );
        }
    );
  }
}
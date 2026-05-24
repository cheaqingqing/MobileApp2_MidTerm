import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mid_term/state_module/theme_logic.dart';
import 'package:mid_term/state_module/grid_style_logic.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  static const primaryColor = Color(0xFF2D91CA);

  @override
  Widget build(BuildContext context) {
    
    final pic = "https://www.shutterstock.com/image-vector/user-profile-icon-vector-avatar-600nw-2558760599.jpg";

    final isDark = context.watch<ThemeLogic>().dark;
    final gridStyle = context.watch<GridstyleLogic>().gridStyle;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.grey[100],
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text("Settings", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 100,
              backgroundImage: NetworkImage(pic),
            ),
          ),
          Divider(),
          _buildSwitchTile(
            icon: Icons.dark_mode,
            title: "Dark Mode",
            value: isDark,
            isDark: isDark,
            onChanged: (_) => context.read<ThemeLogic>().toggleDark(),
          ),
          _buildSwitchTile(
            icon: Icons.grid_view,
            title: "Grid Style",
            value: gridStyle,
            isDark: isDark,
            onChanged: (_) => context.read<GridstyleLogic>().toggleStyle(),
          ),
          _buildSimpleTile(Icons.lock, "Privacy Policy", isDark),
          _buildSimpleTile(Icons.info, "About App", isDark),
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required bool value,
    required bool isDark,
    required Function(bool) onChanged,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SwitchListTile(
        secondary: Icon(icon, color: primaryColor),
        title: Text(title,
            style: TextStyle(color: isDark ? Colors.white : Colors.black)),
        value: value,
        activeThumbColor: primaryColor,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildSimpleTile(IconData icon, String title, bool isDark) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: primaryColor),
        title: Text(title,
            style: TextStyle(color: isDark ? Colors.white : Colors.black)),
        trailing: Icon(Icons.arrow_forward_ios,
            size: 16, color: isDark ? Colors.grey[600] : Colors.grey),
        onTap: () {},
      ),
    );
  }
}

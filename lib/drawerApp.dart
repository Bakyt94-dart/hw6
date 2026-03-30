import 'package:flutter/material.dart';
import 'settingsPage.dart';

class DrawerApp extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const DrawerApp({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.indigo),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  child: Icon(Icons.person),
                ),
                SizedBox(height: 10),
                Text(
                  'Bakha',
                  style: TextStyle(color: Colors.white),
                ),

                SizedBox(height: 4),
                Text('0777200908',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14),
                ),
              ],
            ),
          ),

          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Настройки'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsPage()),
              );
            },
          ),

          SwitchListTile(
            title: Text('Тёмная тема'),
            value: themeMode == ThemeMode.dark,
            onChanged: (_) {
              onToggleTheme();
            },
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'screens/profile_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(ProfileCardApp());
}

class ProfileCardApp extends StatefulWidget {
  @override
  State<ProfileCardApp> createState() => _ProfileCardAppState();
}

class _ProfileCardAppState extends State<ProfileCardApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profile Card App'),
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onSelected: (value) {
                setState(() {
                  if (value == 'Light') _themeMode = ThemeMode.light;
                  if (value == 'Dark') _themeMode = ThemeMode.dark;
                  if (value == 'System') _themeMode = ThemeMode.system;
                });
              },
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'Light', child: Text('Tema Terang')),
                const PopupMenuItem(value: 'Dark', child: Text('Tema Gelap')),
                const PopupMenuItem(
                  value: 'System',
                  child: Text('Ikuti Sistem'),
                ),
              ],
            ),
          ],
        ),
        body: ProfilePage(),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Local state for the visibility switch
  bool _isProfileVisible = true;

  @override
  Widget build(BuildContext context) {
    // This connects this screen to our Global Brain (AppState)
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Account', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile Visibility'),
            trailing: Switch(
              value: _isProfileVisible,
              onChanged: (bool newValue) {
                setState(() {
                  _isProfileVisible = newValue;
                });
              },
            ),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('App Preferences', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          
          // GLOBAL THEME SWITCH
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text('Dark Mode'),
            subtitle: Text(appState.isDarkMode ? 'Dark Mode On' : 'Light Mode On'),
            trailing: Switch(
              value: appState.isDarkMode,
              onChanged: (val) {
                // Tells the provider to toggle the theme for the WHOLE app
                appState.toggleTheme();
              },
            ),
          ),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Log Out', style: TextStyle(color: Colors.red)),
            onTap: () {
              _showLogoutDialog(context);
            },
          ),
        ],
      ),
    );
  }

  // Helper function to keep the build method clean
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to exit?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out successfully')),
              );
            },
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }
}
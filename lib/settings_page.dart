import 'package:flutter/material.dart';
import 'package:untitled30/main.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Myapp.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("Settings"),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Dark Mode"),
            subtitle: const Text("Turn dark theme on or off"),
            value: appState?.isDarkMode ?? false,
            onChanged: (value) {
              appState?.changeTheme(value);
            },
          ),
        ],
      ),
    );
  }
}
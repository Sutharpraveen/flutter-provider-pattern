import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'theme_provider.dart';

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print("ThemeScreen build");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Theme Provider Task"),
      ),
      body: Center(
        child: Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            print("Consumer rebuild");

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  themeProvider.isDarkMode
                      ? Icons.dark_mode
                      : Icons.light_mode,
                  size: 80,
                ),

                const SizedBox(height: 20),

                Text(
                  themeProvider.isDarkMode
                      ? "Dark Mode"
                      : "Light Mode",
                  style: const TextStyle(fontSize: 26),
                ),

                const SizedBox(height: 20),

                Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    context.read<ThemeProvider>().toggleTheme(value);
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

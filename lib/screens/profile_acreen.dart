import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print("Screen Rebuild Hui!"); // Ye tabhi print hoga jab select ki hui value badlegi

    // Sirf 'name' par nazar hai
    final userName = context.select<UserProvider, String>((p) => p.name);

    // Sirf 'age' par nazar hai
    final userAge = context.select<UserProvider, int>((p) => p.age);

    return Scaffold(
      appBar: AppBar(title: const Text("context.select Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Name: $userName", style: const TextStyle(fontSize: 24)),
            Text("Age: $userAge", style: const TextStyle(fontSize: 24)),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => context.read<UserProvider>().updateName("Praveen Suthar"),
              child: const Text("Change Name"),
            ),

            ElevatedButton(
              onPressed: () => context.read<UserProvider>().updateAge(),
              child: const Text("Increase Age"),
            ),
          ],
        ),
      ),
    );
  }
}
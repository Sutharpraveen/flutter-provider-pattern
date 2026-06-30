// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import 'counter_provider.dart';
// import 'theme_provider.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = context.watch<ThemeProvider>();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("MultiProvider Demo"),
//         actions: [
//           Switch(
//             value: themeProvider.isDarkMode,
//             onChanged: (value) {
//               context.read<ThemeProvider>().toggleTheme(value);
//             },
//           ),
//         ],
//       ),
//       body: Center(
//         child: Consumer<CounterProvider>(
//           builder: (context, counterProvider, child) {
//             return Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Text(
//                   "Counter Value",
//                   style: TextStyle(fontSize: 22),
//                 ),
//                 const SizedBox(height: 15),
//                 Text(
//                   counterProvider.count.toString(),
//                   style: const TextStyle(
//                     fontSize: 45,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 25),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     ElevatedButton(
//                       onPressed: () {
//                         context.read<CounterProvider>().decrement();
//                       },
//                       child: const Text("-"),
//                     ),
//                     const SizedBox(width: 10),
//                     ElevatedButton(
//                       onPressed: () {
//                         context.read<CounterProvider>().reset();
//                       },
//                       child: const Text("Reset"),
//                     ),
//                     const SizedBox(width: 10),
//                     ElevatedButton(
//                       onPressed: () {
//                         context.read<CounterProvider>().increment();
//                       },
//                       child: const Text("+"),
//                     ),
//                   ],
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_praveen/screens/profile_acreen.dart';

import 'counter_provider.dart';
import 'theme_provider.dart';
import 'providers/user_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<UserProvider>().fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("MultiProvider Demo"),
        actions: [
          Switch(
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              context.read<ThemeProvider>().toggleTheme(value);
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Counter Section
            Consumer<CounterProvider>(
              builder: (context, counterProvider, child) {
                return Column(
                  children: [
                    const Text(
                      "Counter Value",
                      style: TextStyle(fontSize: 22),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      counterProvider.count.toString(),
                      style: const TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            context.read<CounterProvider>().decrement();
                          },
                          child: const Text("-"),
                        ),

                        const SizedBox(width: 10),

                        ElevatedButton(
                          onPressed: () {
                            context.read<CounterProvider>().reset();
                          },
                          child: const Text("Reset"),
                        ),

                        const SizedBox(width: 10),

                        ElevatedButton(
                          onPressed: () {
                            context.read<CounterProvider>().increment();
                          },
                          child: const Text("+"),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 30),

            const Divider(),

            const SizedBox(height: 10),

            // API Section Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    "Users API Data",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  IconButton(
                    onPressed: () {
                      context.read<UserProvider>().fetchUsers();
                    },
                    icon: const Icon(Icons.refresh),
                  ),
                ],
              ),
            ),

            // API Data Section
            Consumer<UserProvider>(
              builder: (context, userProvider, child) {
                if (userProvider.isLoading) {
                  return const Padding(
                    padding: EdgeInsets.all(30),
                    child: CircularProgressIndicator(),
                  );
                }

                if (userProvider.errorMessage != null) {
                  return Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      userProvider.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                if (userProvider.users.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text("No users found"),
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: userProvider.users.length,
                  itemBuilder: (context, index) {
                    final user = userProvider.users[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        onTap: () {
                          // User ko pass karein taaki Profile screen wahi data dikhaye
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ProfileScreen()),
                          );
                        },
                        leading: CircleAvatar(
                          child: Text(user.id.toString()),
                        ),
                        title: Text(user.name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.email),
                            Text(user.phone),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:provider_praveen/counter_provider.dart';




class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final counterProvider = Provider.of<CounterProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Provider Counter"),
      ),

      body: Center(
        child: Text(counterProvider.count.toString(),style: const TextStyle(fontSize: 40),),
      ),

      floatingActionButton: Row(
        children: [
          FloatingActionButton(onPressed: () => counterProvider.decrement(),child: const Icon(Icons.remove),),
          FloatingActionButton(onPressed: () => counterProvider.reset(),child: const Icon(Icons.refresh),),
          FloatingActionButton(onPressed: () => counterProvider.increment(),child: const Icon(Icons.add),),
        ],
      ),
    );
  }
}

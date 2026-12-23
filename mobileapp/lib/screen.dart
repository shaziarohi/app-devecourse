import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firstapp/provider.dart';

class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<ProviderState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Current Counter Value', style: TextStyle(fontSize: 22)),
            const SizedBox(height: 15),
            Text(
              '${counter.counter}',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<ProviderState>().incrementCounter();
              },
              child: const Text('Increase'),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<ProviderState>().decrementCounter();
              },
              child: const Text('Decrease'),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<ProviderState>().resetCounter();
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}

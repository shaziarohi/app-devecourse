import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firstapp/provider.dart';
import 'package:firstapp/screen.dart' as second;

class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<ProviderState>();

    return Scaffold(
      appBar: AppBar(title: Text('Counter: ${counter.counter}')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${counter.counter}',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            FloatingActionButton(
              onPressed: () {
                context.read<ProviderState>().incrementCounter();
              },
              child: const Icon(Icons.add),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const second.Screen(),
                  ),
                );
              },
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
}

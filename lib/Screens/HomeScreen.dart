import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/CounterProvider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>();

    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                counter.increment();
              },
              icon: const Icon(Icons.add),
            ),
            Text("${counter.counter}"),
            IconButton(
              onPressed: () {
                counter.decrement();
              },
              icon: const Icon(Icons.remove),
            ),
          ],
        ),
      ),
    );
  }
}
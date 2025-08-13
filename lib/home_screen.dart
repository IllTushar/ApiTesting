import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final counter = StateProvider<int>((ref) => 0);

final status = StateProvider<bool>((ref) => false);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print("build1");
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Consumer(
              builder: (context, ref, child) {
                final count = ref.watch(counter);
                print("build2");
                return Center(child: Text("$count"));
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                final count = ref.watch(status);
                print("build3");
                return Switch(
                  value: count,
                  onChanged: (value) {
                    ref.read(status.notifier).state = value;
                  },
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => ref.read(counter.notifier).state--,
                  child: Text("-"),
                ),
                ElevatedButton(
                  onPressed: () => ref.read(counter.notifier).state++,
                  child: Text("+"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

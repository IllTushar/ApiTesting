import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:testing_app/search_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print("build1");
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              ref.read(search.notifier).search(value);
            },
          ),
          Consumer(
            builder: (context, ref, child) {
              print("build2");
              final searching = ref.watch(
                (search).select((state) => state.search),
              );
              return Text(searching);
            },
          ),
          Consumer(
            builder: (context, ref, child) {
              print("build3");
              final change = ref.watch(
                (search).select((state) => state.isChange),
              );
              return Switch(
                value: change,
                onChanged: (value) {
                  ref.read(search.notifier).onChange(value);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

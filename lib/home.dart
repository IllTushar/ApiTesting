import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final home = Provider<String>((ref) {
  return "Hi Tushar's";
});

//Stateless widget -> ConsumerWidget
// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final homes = ref.watch(home);
//     return Scaffold(appBar: AppBar(), body: Center(child: Text(homes)));
//   }
// }

//Stateful widget -> ConsumerStateful widget
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final homes = ref.watch(home);
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text(homes)),
    );
  }
}

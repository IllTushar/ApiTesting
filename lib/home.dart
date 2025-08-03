import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:testing_app/river_pod/flutter_river_pod.dart';

class HomeScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemNotifiers = ref.watch(itemNotifier);
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: itemNotifiers.length,
        itemBuilder: (context, index) {
          final itemIndex = itemNotifiers[index];
          return ListTile(
            title: Text(itemIndex.name),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(onPressed: (){
                  ref.read(itemNotifier.notifier).update(itemIndex.id, "Edit one");
                }, icon: Icon(Icons.edit)),
                IconButton(
                  onPressed: () {
                    ref.read(itemNotifier.notifier).delete(itemIndex.id);
                  },
                  icon: Icon(Icons.delete),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(itemNotifier.notifier).add("Add Item");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

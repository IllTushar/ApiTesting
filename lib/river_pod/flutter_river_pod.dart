import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/item.dart';

final itemNotifier = StateNotifierProvider<ItemNotifier, List<Item>>(
  (ref) => ItemNotifier(),
);

class ItemNotifier extends StateNotifier<List<Item>> {
  ItemNotifier() : super([]);

  void add(String name) {
    final item = Item(id: DateTime.now().toString(), name: name);
    state.add(item);
    state = state.toList();
  }

  void delete(String id) {
    state.removeWhere((item) => item.id == id);
    state = state.toList();
  }

  void update(String id, String names) {
    int indexItem = state.indexWhere((item) => item.id == id);
    state[indexItem].name = names;
    state  =  state.toList();
  }
}

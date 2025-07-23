import 'package:flutter_riverpod/flutter_riverpod.dart';

final search = StateNotifierProvider<SearchNotifier, SearchProvider>((ref) {
  return SearchNotifier();
});

class SearchNotifier extends StateNotifier<SearchProvider> {
  SearchNotifier() : super(SearchProvider(search: "", isChange: false));

  void search(String query) {
    state = state.copyWith(search: query);
  }

  void onChange(bool change) {
    state = state.copyWith(isChange: change);
  }
}

class SearchProvider {
  final String search;
  final bool isChange;

  SearchProvider({required this.search, required this.isChange});

  SearchProvider copyWith({String? search, bool? isChange}) {
    return SearchProvider(
      search: search ?? this.search,
      isChange: isChange ?? this.isChange,
    );
  }
}

import 'package:riverpod/riverpod.dart';

final searchProvider = StateNotifierProvider.autoDispose((ref) {
  return Search();
});

class Search extends StateNotifier<int> {
  Search() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

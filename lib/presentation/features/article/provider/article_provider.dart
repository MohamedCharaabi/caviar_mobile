import 'package:riverpod/riverpod.dart';

final articleProvider = StateNotifierProvider.autoDispose((ref) {
  return Article();
});

class Article extends StateNotifier<int> {
  Article() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

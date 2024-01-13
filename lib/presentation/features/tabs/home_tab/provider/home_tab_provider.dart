import 'package:riverpod/riverpod.dart';

final homeTabProvider = StateNotifierProvider.autoDispose((ref) {
  return HomeTab();
});

class HomeTab extends StateNotifier<int> {
  HomeTab() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

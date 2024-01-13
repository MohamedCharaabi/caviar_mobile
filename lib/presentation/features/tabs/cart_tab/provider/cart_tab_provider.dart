import 'package:riverpod/riverpod.dart';

final cartTabProvider = StateNotifierProvider.autoDispose((ref) {
  return CartTab();
});

class CartTab extends StateNotifier<int> {
  CartTab() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

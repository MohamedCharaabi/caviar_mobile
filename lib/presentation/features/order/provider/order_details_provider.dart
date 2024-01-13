import 'package:riverpod/riverpod.dart';

final orderDetailsProvider = StateNotifierProvider.autoDispose((ref) {
  return OrderDetails();
});

class OrderDetails extends StateNotifier<int> {
  OrderDetails() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

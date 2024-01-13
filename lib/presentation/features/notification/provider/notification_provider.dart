import 'package:riverpod/riverpod.dart';

final notificationProvider = StateNotifierProvider.autoDispose((ref) {
  return Notification();
});

class Notification extends StateNotifier<int> {
  Notification() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

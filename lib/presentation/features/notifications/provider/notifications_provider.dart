import 'package:riverpod/riverpod.dart';

final notificationsProvider = StateNotifierProvider.autoDispose((ref) {
  return Notifications();
});

class Notifications extends StateNotifier<int> {
  Notifications() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

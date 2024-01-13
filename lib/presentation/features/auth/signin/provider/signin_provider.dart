import 'package:riverpod/riverpod.dart';

final signinProvider = StateNotifierProvider.autoDispose((ref) {
  return Signin();
});

class Signin extends StateNotifier<int> {
  Signin() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

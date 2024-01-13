import 'package:riverpod/riverpod.dart';

final otpProvider = StateNotifierProvider.autoDispose((ref) {
  return Otp();
});

class Otp extends StateNotifier<int> {
  Otp() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

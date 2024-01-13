import 'package:riverpod/riverpod.dart';

final settingsProvider = StateNotifierProvider.autoDispose((ref) {
  return Settings();
});

class Settings extends StateNotifier<int> {
  Settings() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

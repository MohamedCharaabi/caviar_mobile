import 'package:riverpod/riverpod.dart';

final profileTabProvider = StateNotifierProvider.autoDispose((ref) {
  return ProfileTab();
});

class ProfileTab extends StateNotifier<int> {
  ProfileTab() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

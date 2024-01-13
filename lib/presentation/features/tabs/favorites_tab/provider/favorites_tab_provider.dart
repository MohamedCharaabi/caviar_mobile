import 'package:riverpod/riverpod.dart';

final favoritesTabProvider = StateNotifierProvider.autoDispose((ref) {
  return FavoritesTab();
});

class FavoritesTab extends StateNotifier<int> {
  FavoritesTab() : super(0);

  void increment() => state++;
  void decrement() => state--;
}

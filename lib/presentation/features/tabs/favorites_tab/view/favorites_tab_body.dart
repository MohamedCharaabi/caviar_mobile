import 'package:caviar/presentation/features/tabs/favorites_tab/provider/provider.dart';
import 'package:flutter/material.dart';

/// {@template favorites_tab_body}
/// Body of the FavoritesTabPage.
///
/// Add what it does
/// {@endtemplate}
class FavoritesTabBody extends ConsumerWidget {
  /// {@macro favorites_tab_body}
  const FavoritesTabBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(favoritesTabProvider);
    return Center(child: Text(count.toString()));
  }
}

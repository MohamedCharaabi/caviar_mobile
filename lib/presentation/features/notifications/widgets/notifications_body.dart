import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/notifications/provider/provider.dart';

/// {@template notifications_body}
/// Body of the NotificationsPage.
///
/// Add what it does
/// {@endtemplate}
class NotificationsBody extends ConsumerWidget {
  /// {@macro notifications_body}
  const NotificationsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(notificationsProvider);
    return Text(count.toString());
  }
}

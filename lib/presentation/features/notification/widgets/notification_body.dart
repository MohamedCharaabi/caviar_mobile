import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/notification/provider/provider.dart';

/// {@template notification_body}
/// Body of the NotificationPage.
///
/// Add what it does
/// {@endtemplate}
class NotificationBody extends ConsumerWidget {
  /// {@macro notification_body}
  const NotificationBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(notificationProvider);
    return Text(count.toString());
  }
}

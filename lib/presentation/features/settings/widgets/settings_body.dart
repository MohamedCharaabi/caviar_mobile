import 'package:caviar/core/constants/string_constants.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/presentation/features/app/provider/app_provider.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/settings/provider/provider.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SettingsBody extends HookConsumerWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appProviderState = ref.watch(appProvider);
    final width = context.width;
    final notificationNewValue = useState(false);

    void onDarkModeChanged(bool newThemeIsDark) {
      ref.read(appProvider.notifier).setThemeMode(
            newThemeIsDark ? ThemeMode.dark : ThemeMode.light,
          );
    }

    void onNotificationChanged(bool notificationIsActivated) {
      notificationNewValue.value = notificationIsActivated;
    }

    void onLanguageClicked() {
      showBottomSheet(
        context: context,
        builder: (context) => const LanguageBottomSheet(),
        backgroundColor: context.theme.colorScheme.background,
      );
    }

    return Column(
      children: <Widget>[
        ListTile(
          leading: Icon(
            Icons.translate,
            color: context.theme.colorScheme.onPrimary,
          ),
          title: Text(
            context.loc.language.capitalizeFirst(),
            style: context.theme.textTheme.bodyMedium,
          ),
          onTap: onLanguageClicked,
          trailing: ClickableAnimation(
            onTap: onLanguageClicked,
            child: const Icon(Icons.arrow_forward_ios),
          ),
        ),
        ListTile(
          leading: Icon(
            Icons.notifications,
            color: context.theme.colorScheme.onPrimary,
          ),
          title: Text(
            context.loc.notifications.capitalizeFirst(),
            style: context.theme.textTheme.bodyMedium,
          ),
          trailing: ClickableAnimation(
            onTap: () {},
            child: Switch.adaptive(
              value: notificationNewValue.value,
              activeColor: context.theme.colorScheme.secondary,
              inactiveTrackColor: context.theme.colorScheme.primary,
              onChanged: onNotificationChanged,
            ),
          ),
        ),
        ListTile(
          leading: Icon(
            Icons.dark_mode,
            color: context.theme.colorScheme.onPrimary,
          ),
          title: Text(
            context.loc.dark_mode.capitalizeFirstOfEach(),
            style: context.theme.textTheme.bodyMedium,
          ),
          trailing: ClickableAnimation(
            onTap: () {},
            child: Switch.adaptive(
              value: appProviderState.themeMode == ThemeMode.dark,
              activeColor: context.theme.colorScheme.secondary,
              inactiveTrackColor: context.theme.colorScheme.primary,
              onChanged: onDarkModeChanged,
            ),
          ),
        ),
        const Gutter(),
        Divider(
          color: context.theme.colorScheme.onBackground,
          height: 1,
        ).hPadding(width * .14),
        const Gutter(),
        ListTile(
          leading: Icon(
            Icons.quiz_outlined,
            color: context.theme.colorScheme.onPrimary,
          ),
          title: Text(
            context.loc.faq.capitalizeFirst(),
            style: context.theme.textTheme.bodyMedium,
          ),
          trailing: ClickableAnimation(
            onTap: () {},
            child: const Icon(Icons.arrow_forward_ios),
          ),
        ),
        ListTile(
          leading: Icon(
            Icons.privacy_tip_outlined,
            color: context.theme.colorScheme.onPrimary,
          ),
          title: Text(
            context.loc.privacy_policy.capitalizeFirstOfEach(),
            style: context.theme.textTheme.bodyMedium,
          ),
          trailing: ClickableAnimation(
            onTap: () {},
            child: const Icon(Icons.arrow_forward_ios),
          ),
        ),
        ListTile(
          leading: Icon(
            Icons.help_outline,
            color: context.theme.colorScheme.onPrimary,
          ),
          title: Text(
            context.loc.help.capitalizeFirst(),
            style: context.theme.textTheme.bodyMedium,
          ),
          trailing: ClickableAnimation(
            onTap: () {},
            child: const Icon(Icons.arrow_forward_ios),
          ),
        ),
      ],
    ).hPadding(15);
  }
}

class LanguageBottomSheet extends ConsumerWidget {
  const LanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppProviderState = ref.watch(appProvider);

    Future<void> onLanguageTap(String language) async {
      ref.read(appProvider.notifier).setLocale(
            Locale(language),
          );
      await GetIt.I<FlutterSecureStorage>()
          .write(key: StringConstants.languageKey, value: language);
      if (context.mounted) {
        Navigator.pop(context);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const Gutter(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.loc.language.capitalizeFirst(),
              style:
                  context.theme.textTheme.titleMedium?.copyWith(fontSize: 20),
            ),
            ClickableAnimation(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                width: 33,
                height: 33,
                decoration: ShapeDecoration(
                  color: context.theme.colorScheme.onBackground,
                  shape: const OvalBorder(),
                  shadows: fixedShadow(context.theme.shadowColor),
                ),
                child: const Icon(Icons.close, color: Colors.black),
              ),
            ),
          ],
        ).hPadding(15),
        const Gutter(),
        const Gutter(),
        ListTile(
          selected: AppProviderState.defaultLocale.languageCode == 'en',
          selectedTileColor: AppProviderState.defaultLocale.languageCode == 'en'
              ? context.theme.colorScheme.secondary
              : null,
          title: Text(
            'English',
            style: context.theme.textTheme.bodyMedium,
          ),
          onTap: () => onLanguageTap('en'),
          trailing: ClickableAnimation(
            onTap: () => onLanguageTap('en'),
            child: const Icon(Icons.arrow_forward_ios),
          ),
        ),
        ListTile(
          selected: AppProviderState.defaultLocale.languageCode == 'fr',
          selectedTileColor: AppProviderState.defaultLocale.languageCode == 'fr'
              ? context.theme.colorScheme.secondary
              : null,
          title: Text(
            'Français',
            style: context.theme.textTheme.bodyMedium,
          ),
          onTap: () => onLanguageTap('fr'),
          trailing: ClickableAnimation(
            onTap: () => onLanguageTap('fr'),
            child: const Icon(Icons.arrow_forward_ios),
          ),
        ),
        ListTile(
          selected: AppProviderState.defaultLocale.languageCode == 'ar',
          selectedTileColor: AppProviderState.defaultLocale.languageCode == 'ar'
              ? context.theme.colorScheme.secondary
              : null,
          trailing: Text(
            'العربية',
            style: context.theme.textTheme.bodyMedium,
          ),
          onTap: () => onLanguageTap('ar'),
          leading: ClickableAnimation(
            onTap: () => onLanguageTap('ar'),
            child: const Icon(Icons.arrow_back_ios),
          ),
        ),
        Gutter(),
        Gutter(),
      ],
    );
  }
}

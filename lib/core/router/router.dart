import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/presentation/features/article/article.dart';
import 'package:caviar/presentation/features/auth/otp/view/otp_page.dart';
import 'package:caviar/presentation/features/auth/signin/view/signin_page.dart';
import 'package:caviar/presentation/features/auth/signup/view/signup_page.dart';
import 'package:caviar/presentation/features/home/home.dart';
import 'package:caviar/presentation/features/notifications/notifications.dart';
import 'package:caviar/presentation/features/onboarding/view/onboarding_page.dart';
import 'package:caviar/presentation/features/order/order.dart';
import 'package:caviar/presentation/features/order/view/qrcode_scan_page.dart';
import 'package:caviar/presentation/features/profile_edit/profile_edit.dart';
import 'package:caviar/presentation/features/search/search.dart';
import 'package:caviar/presentation/features/settings/settings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

GoRouter router({String? initialRoute}) => GoRouter(
      initialLocation: initialRoute ?? RouterPaths.signin,
      routes: [
        GoRoute(
          path: RouterPaths.onboarding,
          builder: (context, state) => const OnboardingPage(),
        ),
        GoRoute(
          path: RouterPaths.home,
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: RouterPaths.signup,
          // builder: (context, state) => const SignupPage(),
          pageBuilder: (context, state) => CustomTransitionPage<void>(
            key: state.pageKey,
            restorationId: state.pageKey.value,
            child: const SignupPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return SlideTransition(
                // opacity: animation,
                position: animation.drive(
                  Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).chain(CurveTween(curve: Curves.ease)),
                ),
                child: child,
              );
            },
          ),
        ),
        GoRoute(
          path: RouterPaths.signin,
          builder: (context, state) => const SigninPage(),
        ),
        GoRoute(
          path: RouterPaths.otp,
          builder: (context, state) => const OtpPage(),
        ),
        GoRoute(
          path: RouterPaths.search,
          builder: (context, state) => const SearchPage(),
        ),
        GoRoute(
          path: RouterPaths.article,
          builder: (context, state) => const ArticlePage(),
        ),
        GoRoute(
          path: RouterPaths.profileEdit,
          builder: (context, state) => const ProfileEditPage(),
        ),
        GoRoute(
          path: RouterPaths.settings,
          builder: (context, state) => const SettingsPage(),
        ),
        GoRoute(
          path: RouterPaths.notifications,
          builder: (context, state) => const NotificationsPage(),
        ),
        GoRoute(
          path: RouterPaths.qrcodeScan,
          builder: (context, state) => const QrCodeScanPage(),
        ),
        GoRoute(
          path: RouterPaths.orderDetails,
          builder: (context, state) => const OrderDetailsPage(),
        ),
        // GoRoute(
        //   path: RouterPaths.cart,
        //   builder: (context, state) => const CartPage(),
        // ),
      ],
    );

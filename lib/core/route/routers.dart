import 'dart:developer';

import 'package:ekoseller/screen/auth/onboard/onboard_screen.dart';
import 'package:ekoseller/screen/auth/register/steps/otp.dart';
import 'package:ekoseller/screen/auth/register/register.dart';
import 'package:ekoseller/screen/user/cart/cart.dart';
import 'package:ekoseller/screen/user/payment_successful/payment_successful.dart';
import 'package:ekoseller/screen/user/products/product_details.dart';
import 'package:ekoseller/screen/user/profile/other/app_review.dart';
import 'package:ekoseller/screen/user/profile/other/edit_profile.dart';
import 'package:ekoseller/screen/user/profile/other/my_address.dart';
import 'package:ekoseller/screen/user/profile/other/personal_info.dart';
import 'package:ekoseller/screen/user/profile/other/settings.dart';
import 'package:ekoseller/screen/user/saving/add_saving.dart';
import 'package:ekoseller/screen/user/saving/no_saving.dart';
import 'package:ekoseller/screen/user/saving/saving.dart';
import 'package:ekoseller/screen/user/saving/saving_payment.dart';
import 'package:ekoseller/screen/user/saving/withdraw_payment.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../screen/auth/login/login.dart';
import '../../screen/auth/reset/reset_password.dart';
import '../../screen/user/dashboard/dashboard.dart';
import '../../screen/user/otp/otp.dart';
import '../../screen/user/profile/profile.dart';
import '../../screen/user/seller/sell_on_market.dart';
import '../components/common/scafford_with_nav.dart';
import '../constant/route.constant.dart';

/// The route configuration

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey =
    GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: AuthRoute.homePath,
      name: AuthRoute.home,
      builder: (BuildContext context, GoRouterState state) {
        return const OnboardScreen();
      },

      routes: <RouteBase>[
        GoRoute(
          path: AuthRoute.loginPath,
          name: AuthRoute.login,
          builder: (BuildContext context, GoRouterState state) {
            return LoginScreen();
          },
        ),
        GoRoute(
          path: AuthRoute.registerPath,
          name: AuthRoute.register,
          builder: (context, state) {
            return RegisterScreen();
          },
        ),
        GoRoute(
          path: AuthRoute.resetPasswordPath,
          name: AuthRoute.resetPassword,
          builder: (context, state) {
            return ResetPassword();
          },
        ),

        // user pages after login
        GoRoute(
          path: UserRoute.basePath,
          //user
          // redirect: (context, state) => "${UserRoute.basePath}${UserRoute.homePath}",
          builder: (context, state) {
            return Container();
          },
          routes: [
            ShellRoute(
              builder: (context, state, child) {
                return ScaffoldWithNavBar(child: child);
              },

              routes: [
                GoRoute(
                  path: UserRoute.homePath,
                  name: UserRoute.home,
                  pageBuilder: (context, state) =>
                      const NoTransitionPage(child: DashboardScreen()),
                ),

                GoRoute(
                  path: UserRoute.savingPath,
                  name: UserRoute.saving,
                  pageBuilder: (context, state) =>
                      const NoTransitionPage(child: NoSaving()),
                ),
                GoRoute(
                  path: UserRoute.cartPath,
                  name: UserRoute.cart,
                  pageBuilder: (context, state) =>
                      const NoTransitionPage(child: Cart()),
                ),

                GoRoute(
                  path: UserRoute.profilePath,
                  name: UserRoute.profile,
                  pageBuilder: (context, state) =>
                      const NoTransitionPage(child: ProfileScreen()),
                ),
              ],
            ),
            GoRoute(
              path: UserRoute.addSavingPath,
              name: UserRoute.addSaving,
              builder: (context, state) {
                return AddSaving();
              },
            ),
            GoRoute(
              path: UserRoute.savingPaymentPath,
              name: UserRoute.savingPayment,
              builder: (context, state) {
                return SavingPayment();
              },
            ),
            GoRoute(
              path: UserRoute.withdrawPaymentPath,
              name: UserRoute.withdrawPayment,
              builder: (context, state) {
                return WithdrawPayment();
              },
            ),
            GoRoute(
              path: UserRoute.paymentSuccessfulPath,
              name: UserRoute.paymentSuccessful,
              builder: (context, state) {
                final extras = state.extra as Map<String, String>?;

                return PaymentSuccessful(
                  title: extras?['title'] ?? "Success",
                  description: extras?['description'] ?? "",
                );
              },
            ),
            GoRoute(
              path: UserRoute.becomeSellerPath,
              name: UserRoute.becomeSeller,
              builder: (context, state) {
                final extras = state.extra as Map<String, String>?;

                return PaymentSuccessful(
                  title: extras?['title'] ?? "Success",
                  description: extras?['description'] ?? "",
                );
              },
            ),
            GoRoute(
              path: UserRoute.productDetailsPath,
              name: UserRoute.productDetails,
              builder: (context, state) {
                final extras = state.extra as Map<String, String>?;

                return ProductDetails(
                  productId: extras?['productId'] as String,

                );
              },
            ),
            GoRoute(
              path: UserRoute.appReviewPath,
              name: UserRoute.appReview,
              builder: (context, state) {
                return AppReview();
              },
            ),
            GoRoute(
              path: UserRoute.editProfilePath,
              name: UserRoute.editProfile,
              builder: (context, state) {
                return EditProfile();
              },
            ),
            GoRoute(
              path: UserRoute.myAddressPath,
              name: UserRoute.myAddress,
              builder: (context, state) {
                return MyAddress();
              },
            ),
            GoRoute(
              path: UserRoute.personalInfoPath,
              name: UserRoute.personalInfo,
              builder: (context, state) {
                return PersonalInfo();
              },
            ), GoRoute(
              path: UserRoute.settingsPath,
              name: UserRoute.settings,
              builder: (context, state) {
                return Settings();
              },
            ),
            GoRoute(
              path: UserRoute.sellPath,
              name: UserRoute.sell,
              builder: (context, state) {
                return SellOnMarket();
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
